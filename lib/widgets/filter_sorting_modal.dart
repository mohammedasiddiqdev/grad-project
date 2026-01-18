import 'package:flutter/material.dart';
import '../consts/app_styles.dart';

class FilterSortingModal extends StatefulWidget {
  final List<String> categories;
  final List<String> selectedCategories;
  final String selectedSorting;
  final double minPrice;
  final double maxPrice;
  final double currentMinPrice;
  final double currentMaxPrice;
  final Function(List<String>, String, double, double) onApply;

  const FilterSortingModal({
    Key? key,
    required this.categories,
    required this.selectedCategories,
    required this.selectedSorting,
    required this.minPrice,
    required this.maxPrice,
    required this.currentMinPrice,
    required this.currentMaxPrice,
    required this.onApply,
  }) : super(key: key);

  @override
  State<FilterSortingModal> createState() => _FilterSortingModalState();
}

class _FilterSortingModalState extends State<FilterSortingModal>
    with SingleTickerProviderStateMixin {
  late TabController _tabController;
  late List<String> _tempSelectedCategories;
  late String _tempSelectedSorting;
  late double _tempMinPrice;
  late double _tempMaxPrice;

  final List<String> _sortingOptions = [
    'Nama (A-Z)',
    'Nama (Z-A)',
    'Price (High-Low)',
    'Price (Low-High)',
  ];

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 2, vsync: this);
    _tempSelectedCategories = List.from(widget.selectedCategories);
    _tempSelectedSorting = widget.selectedSorting;
    _tempMinPrice = widget.currentMinPrice;
    _tempMaxPrice = widget.currentMaxPrice;
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  void _reset() {
    setState(() {
      _tempSelectedCategories = List.from(widget.selectedCategories);
      _tempSelectedSorting = widget.selectedSorting;
      _tempMinPrice = widget.minPrice;
      _tempMaxPrice = widget.maxPrice;
    });
  }

  void _apply() {
    widget.onApply(
      _tempSelectedCategories,
      _tempSelectedSorting,
      _tempMinPrice,
      _tempMaxPrice,
    );
    Navigator.pop(context);
  }

  @override
  Widget build(BuildContext context) {
    final screenHeight = MediaQuery.of(context).size.height;

    return Container(
      decoration: const ShapeDecoration(
        color: Colors.white,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
        ),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          // Header
          Padding(
            padding: const EdgeInsets.symmetric(
              horizontal: AppStyles.spacing20,
              vertical: AppStyles.spacing15,
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  'Filter & Sorting',
                  style: AppStyles.textStyle16w500colorBlack,
                ),
                GestureDetector(
                  onTap: () => Navigator.pop(context),
                  child: const Icon(
                    Icons.close,
                    size: 24,
                    color: AppStyles.darkBlue,
                  ),
                ),
              ],
            ),
          ),
          const Divider(height: 1, color: Color(0xFFE0E0E0)),
          // Tabs
          TabBar(
            controller: _tabController,
            labelColor: AppStyles.primaryBlue,
            unselectedLabelColor: AppStyles.grey,
            indicatorColor: AppStyles.primaryBlue,
            tabs: const [
              Tab(text: 'Filter'),
              Tab(text: 'Sorting'),
            ],
          ),
          // Tab Views
          Expanded(
            child: TabBarView(
              controller: _tabController,
              children: [
                // Filter Tab
                _buildFilterTab(screenHeight),
                // Sorting Tab
                _buildSortingTab(screenHeight),
              ],
            ),
          ),
          // Buttons
          Padding(
            padding: const EdgeInsets.symmetric(
              horizontal: AppStyles.spacing20,
              vertical: AppStyles.spacing15,
            ),
            child: Row(
              children: [
                Expanded(
                  child: OutlinedButton(
                    onPressed: _reset,
                    style: OutlinedButton.styleFrom(
                      side: const BorderSide(
                        color: AppStyles.primaryBlue,
                        width: 2,
                      ),
                      padding: const EdgeInsets.symmetric(vertical: 12),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(
                          AppStyles.borderRadius10,
                        ),
                      ),
                    ),
                    child: Text(
                      'Reset',
                      style: AppStyles.textStyle14w500colorBlack.copyWith(
                        color: AppStyles.primaryBlue,
                      ),
                    ),
                  ),
                ),
                SizedBox(width: AppStyles.spacing15),
                Expanded(
                  child: ElevatedButton(
                    onPressed: _apply,
                    style: ElevatedButton.styleFrom(
                      backgroundColor: AppStyles.primaryBlue,
                      padding: const EdgeInsets.symmetric(vertical: 12),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(
                          AppStyles.borderRadius10,
                        ),
                      ),
                    ),
                    child: Text(
                      'Apply',
                      style: AppStyles.textStyle14w500colorWhite,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildFilterTab(double screenHeight) {
    return SingleChildScrollView(
      padding: const EdgeInsets.symmetric(
        horizontal: AppStyles.spacing20,
        vertical: AppStyles.spacing15,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Price Range Slider
          Text('Harga Range', style: AppStyles.textStyle14w500colorBlack),
          SizedBox(height: AppStyles.spacing10),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                'Rp ${_tempMinPrice.toInt()}',
                style: AppStyles.textStyle12w400colorGrey,
              ),
              Text(
                'Rp ${_tempMaxPrice.toInt()}',
                style: AppStyles.textStyle12w400colorGrey,
              ),
            ],
          ),
          RangeSlider(
            values: RangeValues(_tempMinPrice, _tempMaxPrice),
            min: widget.minPrice,
            max: widget.maxPrice,
            divisions: 100,
            onChanged: (RangeValues values) {
              setState(() {
                _tempMinPrice = values.start;
                _tempMaxPrice = values.end;
              });
            },
            activeColor: AppStyles.primaryBlue,
            inactiveColor: const Color(0xFFE0E0E0),
          ),
          SizedBox(height: screenHeight * 0.04),
          // Categories
          Text(
            'Semua Sub Kategori',
            style: AppStyles.textStyle14w500colorBlack,
          ),
          SizedBox(height: AppStyles.spacing10),
          ...widget.categories.map(
            (category) => GestureDetector(
              onTap: () {
                setState(() {
                  if (_tempSelectedCategories.contains(category)) {
                    _tempSelectedCategories.remove(category);
                  } else {
                    _tempSelectedCategories.add(category);
                  }
                });
              },
              child: Padding(
                padding: const EdgeInsets.symmetric(
                  vertical: AppStyles.spacing12,
                ),
                child: Row(
                  children: [
                    SizedBox(
                      width: 24,
                      height: 24,
                      child: Checkbox(
                        value: _tempSelectedCategories.contains(category),
                        onChanged: (val) {
                          setState(() {
                            if (val == true) {
                              _tempSelectedCategories.add(category);
                            } else {
                              _tempSelectedCategories.remove(category);
                            }
                          });
                        },
                        activeColor: AppStyles.primaryBlue,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(4),
                        ),
                      ),
                    ),
                    SizedBox(width: AppStyles.spacing12),
                    Expanded(
                      child: Text(
                        category,
                        style: AppStyles.textStyle14w400colorBlack,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSortingTab(double screenHeight) {
    return SingleChildScrollView(
      padding: const EdgeInsets.symmetric(
        horizontal: AppStyles.spacing20,
        vertical: AppStyles.spacing15,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text('Sorting', style: AppStyles.textStyle14w500colorBlack),
          SizedBox(height: AppStyles.spacing15),
          ..._sortingOptions.map(
            (option) => GestureDetector(
              onTap: () {
                setState(() {
                  _tempSelectedSorting = option;
                });
              },
              child: Padding(
                padding: const EdgeInsets.symmetric(
                  vertical: AppStyles.spacing12,
                ),
                child: Row(
                  children: [
                    SizedBox(
                      width: 24,
                      height: 24,
                      child: Radio<String>(
                        value: option,
                        groupValue: _tempSelectedSorting,
                        onChanged: (val) {
                          setState(() {
                            _tempSelectedSorting = val ?? option;
                          });
                        },
                        activeColor: AppStyles.primaryBlue,
                      ),
                    ),
                    SizedBox(width: AppStyles.spacing12),
                    Expanded(
                      child: Text(
                        option,
                        style: AppStyles.textStyle14w400colorBlack,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
