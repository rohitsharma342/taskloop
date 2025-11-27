import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import '../utils/constants.dart';

class DateFilterWidget extends StatelessWidget {
  final String selectedDateFilter;
  final DateTimeRange? selectedDateRange;
  final Function(String) onDateFilterChanged;
  final Function(DateTimeRange?) onDateRangeChanged;

  const DateFilterWidget({
    Key? key,
    required this.selectedDateFilter,
    required this.selectedDateRange,
    required this.onDateFilterChanged,
    required this.onDateRangeChanged,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Date Filter',
          style: TextStyle(
            fontWeight: FontWeight.w600,
            color: AppConstants.textPrimary,
          ),
        ),
        SizedBox(height: AppConstants.paddingSmall),
        Wrap(
          spacing: AppConstants.paddingSmall,
          runSpacing: AppConstants.paddingSmall / 2,
          children: [
            _buildDateFilterChip('All'),
            _buildDateFilterChip('Today'),
            _buildDateFilterChip('This Week'),
            _buildDateFilterChip('This Month'),
            _buildDateFilterChip('Overdue'),
            _buildCustomDateChip(context),
          ],
        ),
        if (selectedDateRange != null) ...<Widget>[
          SizedBox(height: AppConstants.paddingSmall),
          Container(
            padding: EdgeInsets.symmetric(
              horizontal: 12,
              vertical: 8,
            ),
            decoration: BoxDecoration(
              color: AppConstants.primaryColor.withOpacity(0.1),
              borderRadius: BorderRadius.circular(20),
              border: Border.all(
                color: AppConstants.primaryColor.withOpacity(0.3),
              ),
            ),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Icon(
                  Icons.date_range,
                  size: 16,
                  color: AppConstants.primaryColor,
                ),
                SizedBox(width: 6),
                Text(
                  '${DateFormat('MMM dd').format(selectedDateRange!.start)} - ${DateFormat('MMM dd').format(selectedDateRange!.end)}',
                  style: TextStyle(
                    fontSize: 12,
                    fontWeight: FontWeight.w500,
                    color: AppConstants.primaryColor,
                  ),
                ),
                SizedBox(width: 6),
                GestureDetector(
                  onTap: () => onDateRangeChanged(null),
                  child: Icon(
                    Icons.close,
                    size: 16,
                    color: AppConstants.primaryColor,
                  ),
                ),
              ],
            ),
          ),
        ],
      ],
    );
  }

  Widget _buildDateFilterChip(String filter) {
    final isSelected = selectedDateFilter == filter;
    return FilterChip(
      label: Text(filter),
      selected: isSelected,
      onSelected: (selected) {
        if (selected) {
          onDateFilterChanged(filter);
        }
      },
      selectedColor: AppConstants.primaryColor.withOpacity(0.2),
      checkmarkColor: AppConstants.primaryColor,
      labelStyle: TextStyle(
        fontSize: 12,
        fontWeight: isSelected ? FontWeight.w600 : FontWeight.normal,
      ),
    );
  }

  Widget _buildCustomDateChip(BuildContext context) {
    final isSelected = selectedDateFilter == 'Custom';
    return FilterChip(
      label: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(
            Icons.calendar_today,
            size: 14,
            color: isSelected ? AppConstants.primaryColor : AppConstants.textSecondary,
          ),
          SizedBox(width: 4),
          Text('Custom'),
        ],
      ),
      selected: isSelected,
      onSelected: (selected) async {
        if (selected) {
          final DateTimeRange? picked = await showDateRangePicker(
            context: context,
            firstDate: DateTime.now().subtract(Duration(days: 365)),
            lastDate: DateTime.now().add(Duration(days: 365)),
            initialDateRange: selectedDateRange,
            builder: (context, child) {
              return Theme(
                data: Theme.of(context).copyWith(
                  colorScheme: Theme.of(context).colorScheme.copyWith(
                    primary: AppConstants.primaryColor,
                  ),
                ),
                child: child!,
              );
            },
          );
          
          if (picked != null) {
            onDateRangeChanged(picked);
          }
        }
      },
      selectedColor: AppConstants.primaryColor.withOpacity(0.2),
      checkmarkColor: AppConstants.primaryColor,
      labelStyle: TextStyle(
        fontSize: 12,
        fontWeight: isSelected ? FontWeight.w600 : FontWeight.normal,
      ),
    );
  }
}