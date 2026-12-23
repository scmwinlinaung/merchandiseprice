import 'package:fl_chart/fl_chart.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

import '../../../common/utils/date_formation.dart';
import '../../../common/utils/interstitial_ad_manager.dart';
import '../../../common/widgets/custom_loading.dart';
import '../../../common/widgets/empty_image.dart';
import '../../../constants/color_constant.dart';
import '../../../models/summary_of_item.dart';
import '../../../services/chart_service.dart';

enum ChartRange { week, month, sixMonths, year }

extension ChartRangeInfo on ChartRange {
  int get days {
    switch (this) {
      case ChartRange.week:
        return 7;
      case ChartRange.month:
        return 30;
      case ChartRange.sixMonths:
        return 180;
      case ChartRange.year:
        return 365;
    }
  }

  String get label {
    switch (this) {
      case ChartRange.week:
        return '1W';
      case ChartRange.month:
        return '1M';
      case ChartRange.sixMonths:
        return '6M';
      case ChartRange.year:
        return '1Y';
    }
  }

  /// Only the 1-week view is free; longer ranges show an interstitial ad.
  bool get requiresAd => this != ChartRange.week;
}

/// Line chart of an item's average sell price with selectable time ranges.
/// Ranges longer than one week show an interstitial ad before loading.
class ItemPriceHistoryChart extends StatefulWidget {
  const ItemPriceHistoryChart({
    super.key,
    required this.itemId,
    required this.locationId,
  });

  final String itemId;
  final String locationId;

  @override
  State<ItemPriceHistoryChart> createState() => _ItemPriceHistoryChartState();
}

class _ItemPriceHistoryChartState extends State<ItemPriceHistoryChart> {
  static const double chartHeight = 260;

  final interstitialAdManager = InterstitialAdManager();
  final ChartService chartService = ChartService();
  final DateFormat dayFormat = DateFormat('d/M');
  final DateFormat monthFormat = DateFormat('MMM');

  ChartRange selectedRange = ChartRange.week;
  List<FlSpot> spots = [];
  bool isLoading = false;

  @override
  void initState() {
    super.initState();
    // Preload while the user is still looking at the free 1-week chart.
    interstitialAdManager.load();
    fetchHistory(selectedRange);
  }

  @override
  void dispose() {
    interstitialAdManager.dispose();
    super.dispose();
  }

  void onRangeSelected(ChartRange range) {
    if (range == selectedRange) return;
    setState(() => selectedRange = range);

    if (range.requiresAd) {
      interstitialAdManager.showWhenReady();
    }
    fetchHistory(range);
  }

  Future<void> fetchHistory(ChartRange range) async {
    if (widget.itemId.isEmpty || widget.locationId.isEmpty) return;

    setState(() => isLoading = true);
    final endDate = DateTime.now();
    final startDate = endDate.subtract(Duration(days: range.days));
    final dateFormation = DateFormation();

    try {
      final summaryList = await chartService.summaryOfAItemPrice(
        widget.itemId,
        widget.locationId,
        "${dateFormation.convertDateToYYYYMMDDString(startDate)} 00:00:00",
        "${dateFormation.convertDateToYYYYMMDDString(endDate)} 24:00:00",
      );

      if (!mounted) return;
      setState(() => spots = _buildSpots(summaryList));
    } catch (e) {
      if (!mounted) return;
      setState(() => spots = []);
    } finally {
      if (mounted) setState(() => isLoading = false);
    }
  }

  /// One spot per day; when a day has several records (multiple markets)
  /// their average sell price is used.
  /// X-axis domain in day units: midnight of (today - range days) to
  /// midnight of today, so bottom labels land on whole days.
  double _startInDays() {
    const msPerDay = Duration.millisecondsPerDay;
    final now = DateTime.now();
    final startDay = DateTime(now.year, now.month, now.day)
        .subtract(Duration(days: selectedRange.days));
    return startDay.millisecondsSinceEpoch / msPerDay;
  }

  List<FlSpot> _buildSpots(List<SummaryOfItem> summaryList) {
    const msPerDay = Duration.millisecondsPerDay;
    final startInDays = _startInDays();
    final endInDays = startInDays + selectedRange.days;

    final Map<int, List<double>> priceByDay = {};
    for (final summary in summaryList) {
      if (summary.priceHistory.isEmpty) continue;
      final day =
          summary.date.millisecondsSinceEpoch ~/ msPerDay;
      final avgSellPrice = summary.priceHistory
              .map((history) => history.sellPrice)
              .reduce((value, element) => value + element) /
          summary.priceHistory.length;
      priceByDay.putIfAbsent(day, () => []).add(avgSellPrice);
    }

    final builtSpots = priceByDay.entries
        .map((entry) {
          final prices = entry.value;
          final avg = prices.reduce((a, b) => a + b) / prices.length;
          return FlSpot(entry.key.toDouble(), avg);
        })
        .toList()
      ..sort((a, b) => a.x.compareTo(b.x));

    // Clamp inside the selected window so the line always spans it.
    return builtSpots
        .map((spot) => FlSpot(spot.x.clamp(startInDays, endInDays), spot.y))
        .toList();
  }

  String _bottomTitle(double dayValue) {
    final date =
        DateTime.fromMillisecondsSinceEpoch((dayValue * 86400000).toInt());
    switch (selectedRange) {
      case ChartRange.week:
      case ChartRange.month:
        return dayFormat.format(date);
      case ChartRange.sixMonths:
      case ChartRange.year:
        return monthFormat.format(date);
    }
  }

  double get _bottomInterval {
    switch (selectedRange) {
      case ChartRange.week:
        return 2;
      case ChartRange.month:
        return 5;
      case ChartRange.sixMonths:
        return 30;
      case ChartRange.year:
        return 60;
    }
  }

  String _compactPrice(double value) {
    if (value >= 1000000) return "${(value / 1000000).toStringAsFixed(1)}M";
    if (value >= 1000) return "${(value / 1000).toStringAsFixed(1)}K";
    return value.toStringAsFixed(0);
  }

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 2,
      margin: const EdgeInsets.fromLTRB(10, 8, 10, 4),
      child: Padding(
        padding: const EdgeInsets.fromLTRB(8, 8, 16, 8),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Own line so all four range chips always fit and stay visible.
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: ChartRange.values
                  .map((range) => _rangeChip(range))
                  .toList(),
            ),
            const SizedBox(height: 8),
            SizedBox(
              height: chartHeight,
              child: isLoading && spots.isEmpty
                  ? const Center(child: CustomLoading())
                  : spots.isEmpty
                      ? const EmptyImage()
                      : _buildChart(),
            ),
          ],
        ),
      ),
    );
  }

  Widget _rangeChip(ChartRange range) {
    final isSelected = range == selectedRange;
    return Padding(
      padding: const EdgeInsets.only(left: 4),
      child: ChoiceChip(
        label: Text(range.label),
        selected: isSelected,
        selectedColor: ColorConstant.primary,
        labelStyle: TextStyle(
          color: isSelected ? Colors.white : Colors.black87,
          fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
        ),
        visualDensity: VisualDensity.compact,
        onSelected: (_) => onRangeSelected(range),
      ),
    );
  }

  Widget _buildChart() {
    final values = spots.map((spot) => spot.y).toList();
    final minY = values.reduce((a, b) => a < b ? a : b);
    final maxY = values.reduce((a, b) => a > b ? a : b);
    final padding = (maxY - minY) * 0.1 + 1;
    final leftInterval = (maxY - minY) / 4;

    final startInDays = _startInDays();
    final endInDays = startInDays + selectedRange.days;

    return LineChart(
      LineChartData(
        minX: startInDays,
        maxX: endInDays,
        minY: minY - padding,
        maxY: maxY + padding,
        lineTouchData: const LineTouchData(handleBuiltInTouches: true),
        lineBarsData: [
          LineChartBarData(
            spots: spots,
            color: ColorConstant.primary,
            isCurved: true,
            barWidth: 3,
            preventCurveOverShooting: true,
            belowBarData: BarAreaData(
              show: true,
              gradient: LinearGradient(
                colors: [
                  ColorConstant.primary.withOpacity(0.3),
                  ColorConstant.primary.withOpacity(0.05),
                ],
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
              ),
            ),
            dotData: FlDotData(show: spots.length <= 40),
          ),
        ],
        borderData: FlBorderData(show: false),
        titlesData: FlTitlesData(
          bottomTitles: AxisTitles(
            sideTitles: SideTitles(
              showTitles: true,
              interval: _bottomInterval,
              reservedSize: 26,
              getTitlesWidget: (value, meta) => SideTitleWidget(
                axisSide: meta.axisSide,
                space: 4,
                child: Text(
                  _bottomTitle(value),
                  style: const TextStyle(fontSize: 10),
                ),
              ),
            ),
          ),
          leftTitles: AxisTitles(
            sideTitles: SideTitles(
              showTitles: true,
              interval: leftInterval <= 0 ? 1 : leftInterval,
              reservedSize: 42,
              getTitlesWidget: (value, meta) => SideTitleWidget(
                axisSide: meta.axisSide,
                space: 4,
                child: Text(
                  _compactPrice(value),
                  style: const TextStyle(fontSize: 10),
                ),
              ),
            ),
          ),
          topTitles:
              const AxisTitles(sideTitles: SideTitles(showTitles: false)),
          rightTitles:
              const AxisTitles(sideTitles: SideTitles(showTitles: false)),
        ),
        gridData: FlGridData(
          show: true,
          drawVerticalLine: false,
          horizontalInterval: leftInterval <= 0 ? 1 : leftInterval,
          getDrawingHorizontalLine: (value) => const FlLine(
            color: Colors.black12,
            strokeWidth: 1,
          ),
        ),
      ),
    );
  }
}
