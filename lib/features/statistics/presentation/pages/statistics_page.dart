import 'package:fl_chart/fl_chart.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:intl/intl.dart';
import '../../../dashboard/data/models/dashboard_model.dart';
import '../../../dashboard/data/models/monthly_statistic_model.dart';
import '../../../transaction/data/models/transaction_model.dart';
import '../bloc/statistics_bloc.dart';
import '../bloc/statistics_event.dart';
import '../bloc/statistics_state.dart';
import '../../../../shared/widgets/loading_state_widget.dart';
import '../../../../shared/widgets/error_state_widget.dart';
import '../../../../shared/widgets/empty_state_widget.dart';

class StatisticsPage extends StatefulWidget {
  const StatisticsPage({super.key});

  @override
  State<StatisticsPage> createState() => _StatisticsPageState();
}

class _StatisticsPageState extends State<StatisticsPage> {
  final NumberFormat _currency = NumberFormat.currency(
    locale: 'id_ID',
    symbol: 'Rp ',
    decimalDigits: 0,
  );

  @override
  void initState() {
    super.initState();
    context.read<StatisticsBloc>().add(LoadStatistics());
  }

  void _previousMonth(DateTime current) {
    final newMonth = DateTime(current.year, current.month - 1);
    context.read<StatisticsBloc>().add(ChangeMonth(newMonth));
  }

  void _nextMonth(DateTime current) {
    final newMonth = DateTime(current.year, current.month + 1);
    context.read<StatisticsBloc>().add(ChangeMonth(newMonth));
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'Statistics',
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
      ),
      body: BlocConsumer<StatisticsBloc, StatisticsState>(
        listener: (context, state) {
          if (state is StatisticsError) {
            ScaffoldMessenger.of(
              context,
            ).showSnackBar(SnackBar(content: Text(state.message)));
          }
        },
        builder: (context, state) {
          if (state is StatisticsLoading || state is StatisticsInitial) {
            return const LoadingStateWidget(isList: true, listCount: 4);
          } else if (state is StatisticsError) {
            return ErrorStateWidget(
              message: state.message,
              onRetry: () => context.read<StatisticsBloc>().add(LoadStatistics()),
            );
          } else if (state is StatisticsLoaded) {
            return _buildContent(context, state);
          }
          return const SizedBox.shrink();
        },
      ),
    );
  }

  Widget _buildContent(BuildContext context, StatisticsLoaded state) {
    final selectedMonth = state.selectedMonth;
    final transactions = state.data.transactions.where((t) {
      return t.transactionDate.year == selectedMonth.year &&
          t.transactionDate.month == selectedMonth.month;
    }).toList();

    return RefreshIndicator(
      onRefresh: () async {
        context.read<StatisticsBloc>().add(RefreshStatistics());
      },
      child: SingleChildScrollView(
        physics: const AlwaysScrollableScrollPhysics(),
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            _buildMonthFilter(selectedMonth),
            const SizedBox(height: 24),
            _buildDashboard(state.data.dashboard, transactions),
            const SizedBox(height: 32),
            const Text(
              'Income vs Expense',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 16),
            _buildChart(state.data.monthlyChart),
            const SizedBox(height: 32),
            if (transactions.isEmpty)
              const EmptyStateWidget(
                icon: Icons.bar_chart,
                title: 'No statistics available',
                description: 'Add some transactions for this month',
              )
            else ...[
              const Text(
                'Monthly Summary',
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 16),
              _buildSummaryCards(transactions),
              const SizedBox(height: 32),
              const Text(
                'Expense by Category',
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 16),
              _buildExpenseByCategory(transactions),
            ],
            const SizedBox(height: 32),
          ],
        ),
      ),
    );
  }

  Widget _buildMonthFilter(DateTime selectedMonth) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        IconButton(
          icon: const Icon(Icons.chevron_left),
          onPressed: () => _previousMonth(selectedMonth),
        ),
        Text(
          DateFormat('MMMM yyyy').format(selectedMonth),
          style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
        ),
        IconButton(
          icon: const Icon(Icons.chevron_right),
          onPressed: () => _nextMonth(selectedMonth),
        ),
      ],
    );
  }

  Widget _buildDashboard(
    DashboardModel dashboard,
    List<TransactionModel> transactions,
  ) {
    double monthIncome = 0;
    double monthExpense = 0;
    for (var t in transactions) {
      if (t.type.toLowerCase() == 'income') {
        monthIncome += t.amount;
      } else {
        monthExpense += t.amount;
      }
    }

    return Column(
      children: [
        _buildStatCard(
          title: 'Total Balance',
          amount: dashboard.balance,
          icon: Icons.account_balance_wallet,
          color: Colors.blue,
        ),
        const SizedBox(height: 16),
        Row(
          children: [
            Expanded(
              child: _buildStatCard(
                title: 'Total Income',
                amount: monthIncome,
                icon: Icons.arrow_downward,
                color: Colors.green,
                isSmall: true,
              ),
            ),
            const SizedBox(width: 16),
            Expanded(
              child: _buildStatCard(
                title: 'Total Expense',
                amount: monthExpense,
                icon: Icons.arrow_upward,
                color: Colors.red,
                isSmall: true,
              ),
            ),
          ],
        ),
      ],
    );
  }

  Widget _buildStatCard({
    required String title,
    required double amount,
    required IconData icon,
    required Color color,
    bool isSmall = false,
  }) {
    return Container(
      padding: EdgeInsets.all(isSmall ? 16 : 24),
      decoration: BoxDecoration(
        color: Theme.of(context).colorScheme.surface,
        borderRadius: BorderRadius.circular(24),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withAlpha(10),
            blurRadius: 15,
            offset: const Offset(0, 5),
          ),
        ],
      ),
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: color.withAlpha(30),
              borderRadius: BorderRadius.circular(16),
            ),
            child: Icon(icon, color: color),
          ),
          SizedBox(width: isSmall ? 12 : 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: TextStyle(
                    color: Theme.of(
                      context,
                    ).colorScheme.onSurface.withAlpha(150),
                    fontSize: isSmall ? 14 : 16,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  _currency.format(amount),
                  style: TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: isSmall ? 16 : 24,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildChart(List<MonthlyStatisticModel> monthlyChart) {
    if (monthlyChart.isEmpty) {
      return const SizedBox(
        height: 200,
        child: Center(child: Text('No chart data available')),
      );
    }

    final maxY = monthlyChart.fold(0.0, (prev, element) {
      final maxVal = element.income > element.expense
          ? element.income
          : element.expense;
      return maxVal > prev ? maxVal : prev;
    });

    return Container(
      height: 300,
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: const Color(0xFF1E1E1E), // Dark theme matching Spendly
        borderRadius: BorderRadius.circular(24),
      ),
      child: LineChart(
        LineChartData(
          gridData: FlGridData(
            show: true,
            drawVerticalLine: false,
            getDrawingHorizontalLine: (value) {
              return FlLine(color: Colors.white.withAlpha(20), strokeWidth: 1);
            },
          ),
          titlesData: FlTitlesData(
            show: true,
            rightTitles: const AxisTitles(
              sideTitles: SideTitles(showTitles: false),
            ),
            topTitles: const AxisTitles(
              sideTitles: SideTitles(showTitles: false),
            ),
            bottomTitles: AxisTitles(
              sideTitles: SideTitles(
                showTitles: true,
                reservedSize: 30,
                interval: 1,
                getTitlesWidget: (value, meta) {
                  if (value.toInt() < 0 ||
                      value.toInt() >= monthlyChart.length) {
                    return const Text('');
                  }
                  return Padding(
                    padding: const EdgeInsets.only(top: 8.0),
                    child: Text(
                      monthlyChart[value.toInt()].month.substring(0, 3),
                      style: const TextStyle(color: Colors.grey, fontSize: 12),
                    ),
                  );
                },
              ),
            ),
            leftTitles: AxisTitles(
              sideTitles: SideTitles(
                showTitles: true,
                reservedSize: 40,
                getTitlesWidget: (value, meta) {
                  if (value == 0) return const Text('');
                  return Text(
                    NumberFormat.compact().format(value),
                    style: const TextStyle(color: Colors.grey, fontSize: 12),
                  );
                },
              ),
            ),
          ),
          borderData: FlBorderData(show: false),
          minX: 0,
          maxX: (monthlyChart.length - 1).toDouble(),
          minY: 0,
          maxY: maxY * 1.2,
          lineBarsData: [
            LineChartBarData(
              spots: monthlyChart.asMap().entries.map((e) {
                return FlSpot(e.key.toDouble(), e.value.income);
              }).toList(),
              isCurved: true,
              color: Colors.green,
              barWidth: 3,
              isStrokeCapRound: true,
              dotData: const FlDotData(show: false),
              belowBarData: BarAreaData(
                show: true,
                color: Colors.green.withAlpha(30),
              ),
            ),
            LineChartBarData(
              spots: monthlyChart.asMap().entries.map((e) {
                return FlSpot(e.key.toDouble(), e.value.expense);
              }).toList(),
              isCurved: true,
              color: Colors.red,
              barWidth: 3,
              isStrokeCapRound: true,
              dotData: const FlDotData(show: false),
              belowBarData: BarAreaData(
                show: true,
                color: Colors.red.withAlpha(30),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildSummaryCards(List<TransactionModel> transactions) {
    double totalIncome = 0;
    double totalExpense = 0;
    int incomeCount = 0;
    int expenseCount = 0;

    final Map<String, double> incomeByCategory = {};
    final Map<String, double> expenseByCategory = {};

    for (var t in transactions) {
      if (t.type.toLowerCase() == 'income') {
        totalIncome += t.amount;
        incomeCount++;
        final catName = t.category?.name ?? 'Other';
        incomeByCategory[catName] = (incomeByCategory[catName] ?? 0) + t.amount;
      } else {
        totalExpense += t.amount;
        expenseCount++;
        final catName = t.category?.name ?? 'Other';
        expenseByCategory[catName] =
            (expenseByCategory[catName] ?? 0) + t.amount;
      }
    }

    String highestExpenseCat = '-';
    double highestExpenseAmount = 0;
    expenseByCategory.forEach((key, value) {
      if (value > highestExpenseAmount) {
        highestExpenseAmount = value;
        highestExpenseCat = key;
      }
    });

    String highestIncomeCat = '-';
    double highestIncomeAmount = 0;
    incomeByCategory.forEach((key, value) {
      if (value > highestIncomeAmount) {
        highestIncomeAmount = value;
        highestIncomeCat = key;
      }
    });

    final avgExpense = expenseCount > 0 ? totalExpense / expenseCount : 0.0;
    final avgIncome = incomeCount > 0 ? totalIncome / incomeCount : 0.0;
    final totalTx = transactions.length;

    return Wrap(
      spacing: 16,
      runSpacing: 16,
      children: [
        _buildSummaryCard('Highest Expense', highestExpenseCat, Colors.red),
        _buildSummaryCard('Highest Income', highestIncomeCat, Colors.green),
        _buildSummaryCard(
          'Total Transactions',
          totalTx.toString(),
          Colors.blue,
        ),
        _buildSummaryCard(
          'Avg Expense',
          _currency.format(avgExpense),
          Colors.orange,
        ),
        _buildSummaryCard(
          'Avg Income',
          _currency.format(avgIncome),
          Colors.teal,
        ),
      ],
    );
  }

  Widget _buildSummaryCard(String title, String value, Color color) {
    return Container(
      width: (MediaQuery.of(context).size.width - 48) / 2,
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Theme.of(context).colorScheme.surface,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: color.withAlpha(50)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(title, style: TextStyle(color: Colors.grey[600], fontSize: 12)),
          const SizedBox(height: 8),
          Text(
            value,
            style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
          ),
        ],
      ),
    );
  }

  Color _hexToColor(String hexString) {
    final buffer = StringBuffer();
    if (hexString.length == 6 || hexString.length == 7) buffer.write('ff');
    buffer.write(hexString.replaceFirst('#', ''));
    try {
      return Color(int.parse(buffer.toString(), radix: 16));
    } catch (e) {
      return Colors.blue;
    }
  }

  Widget _buildExpenseByCategory(List<TransactionModel> transactions) {
    final expenses = transactions
        .where((t) => t.type.toLowerCase() != 'income')
        .toList();
    if (expenses.isEmpty) {
      return const Center(child: Text('No expenses this month'));
    }

    final Map<String, double> categorySums = {};
    final Map<String, String> categoryColors = {};
    final Map<String, String> categoryIcons = {};

    double totalExpense = 0;

    for (var t in expenses) {
      final cat = t.category;
      final name = cat?.name ?? 'Other';
      categorySums[name] = (categorySums[name] ?? 0) + t.amount;
      if (cat != null) {
        categoryColors[name] = cat.color;
        categoryIcons[name] = cat.icon;
      }
      totalExpense += t.amount;
    }

    final sortedCategories = categorySums.entries.toList()
      ..sort((a, b) => b.value.compareTo(a.value));

    List<PieChartSectionData> sections = [];
    for (int i = 0; i < sortedCategories.length; i++) {
      final entry = sortedCategories[i];
      final colorHex = categoryColors[entry.key] ?? '#808080';
      sections.add(
        PieChartSectionData(
          color: _hexToColor(colorHex),
          value: entry.value,
          title: '${((entry.value / totalExpense) * 100).toStringAsFixed(1)}%',
          radius: 50,
          titleStyle: const TextStyle(
            fontSize: 12,
            fontWeight: FontWeight.bold,
            color: Colors.white,
          ),
        ),
      );
    }

    return Column(
      children: [
        SizedBox(
          height: 200,
          child: PieChart(
            PieChartData(
              sectionsSpace: 2,
              centerSpaceRadius: 40,
              sections: sections,
            ),
          ),
        ),
        const SizedBox(height: 24),
        ...sortedCategories.map((entry) {
          final colorHex = categoryColors[entry.key] ?? '#808080';
          final percentage = (entry.value / totalExpense) * 100;
          return ListTile(
            leading: CircleAvatar(
              backgroundColor: _hexToColor(colorHex).withAlpha(50),
              child: Icon(
                Icons.category,
                color: _hexToColor(colorHex),
              ), // Can map iconStr properly if we have an icon helper
            ),
            title: Text(entry.key),
            subtitle: Text('${percentage.toStringAsFixed(1)}%'),
            trailing: Text(
              _currency.format(entry.value),
              style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
            ),
          );
        }),
      ],
    );
  }

  // Deleted _buildEmptyState, _buildError, and _buildShimmer
}
