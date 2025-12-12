import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

// ============================================================================
// DATA MODELS
// ============================================================================

class ConversionCategory {
  final String name;
  final IconData icon;
  final List<UnitDefinition> units;
  final bool isTemperature;

  const ConversionCategory({
    required this.name,
    required this.icon,
    required this.units,
    this.isTemperature = false,
  });
}

class UnitDefinition {
  final String name;
  final String symbol;
  final double toBaseMultiplier;

  const UnitDefinition({
    required this.name,
    required this.symbol,
    required this.toBaseMultiplier,
  });
}

// ============================================================================
// CONVERSION DATA
// ============================================================================

class ConversionData {
  static final List<ConversionCategory> categories = [
    ConversionCategory(
      name: 'Length',
      icon: Icons.straighten,
      units: [
        UnitDefinition(name: 'Meters', symbol: 'm', toBaseMultiplier: 1.0),
        UnitDefinition(name: 'Kilometers', symbol: 'km', toBaseMultiplier: 1000.0),
        UnitDefinition(name: 'Centimeters', symbol: 'cm', toBaseMultiplier: 0.01),
        UnitDefinition(name: 'Millimeters', symbol: 'mm', toBaseMultiplier: 0.001),
        UnitDefinition(name: 'Miles', symbol: 'mi', toBaseMultiplier: 1609.344),
        UnitDefinition(name: 'Yards', symbol: 'yd', toBaseMultiplier: 0.9144),
        UnitDefinition(name: 'Feet', symbol: 'ft', toBaseMultiplier: 0.3048),
        UnitDefinition(name: 'Inches', symbol: 'in', toBaseMultiplier: 0.0254),
      ],
    ),
    ConversionCategory(
      name: 'Weight',
      icon: Icons.monitor_weight,
      units: [
        UnitDefinition(name: 'Kilograms', symbol: 'kg', toBaseMultiplier: 1.0),
        UnitDefinition(name: 'Grams', symbol: 'g', toBaseMultiplier: 0.001),
        UnitDefinition(name: 'Milligrams', symbol: 'mg', toBaseMultiplier: 0.000001),
        UnitDefinition(name: 'Metric Tons', symbol: 't', toBaseMultiplier: 1000.0),
        UnitDefinition(name: 'Pounds', symbol: 'lb', toBaseMultiplier: 0.453592),
        UnitDefinition(name: 'Ounces', symbol: 'oz', toBaseMultiplier: 0.0283495),
        UnitDefinition(name: 'Tons (US)', symbol: 'ton', toBaseMultiplier: 907.185),
      ],
    ),
    ConversionCategory(
      name: 'Temperature',
      icon: Icons.thermostat,
      units: [
        UnitDefinition(name: 'Celsius', symbol: '°C', toBaseMultiplier: 1.0),
        UnitDefinition(name: 'Fahrenheit', symbol: '°F', toBaseMultiplier: 1.0),
        UnitDefinition(name: 'Kelvin', symbol: 'K', toBaseMultiplier: 1.0),
      ],
      isTemperature: true,
    ),
    ConversionCategory(
      name: 'Area',
      icon: Icons.crop_square,
      units: [
        UnitDefinition(name: 'Square Meters', symbol: 'm²', toBaseMultiplier: 1.0),
        UnitDefinition(name: 'Square Kilometers', symbol: 'km²', toBaseMultiplier: 1000000.0),
        UnitDefinition(name: 'Square Centimeters', symbol: 'cm²', toBaseMultiplier: 0.0001),
        UnitDefinition(name: 'Hectares', symbol: 'ha', toBaseMultiplier: 10000.0),
        UnitDefinition(name: 'Square Miles', symbol: 'mi²', toBaseMultiplier: 2589988.11),
        UnitDefinition(name: 'Square Feet', symbol: 'ft²', toBaseMultiplier: 0.092903),
        UnitDefinition(name: 'Square Inches', symbol: 'in²', toBaseMultiplier: 0.00064516),
        UnitDefinition(name: 'Acres', symbol: 'ac', toBaseMultiplier: 4046.86),
      ],
    ),
    ConversionCategory(
      name: 'Volume',
      icon: Icons.water_drop,
      units: [
        UnitDefinition(name: 'Liters', symbol: 'L', toBaseMultiplier: 1.0),
        UnitDefinition(name: 'Milliliters', symbol: 'mL', toBaseMultiplier: 0.001),
        UnitDefinition(name: 'Cubic Meters', symbol: 'm³', toBaseMultiplier: 1000.0),
        UnitDefinition(name: 'Cubic Centimeters', symbol: 'cm³', toBaseMultiplier: 0.001),
        UnitDefinition(name: 'Gallons (US)', symbol: 'gal', toBaseMultiplier: 3.78541),
        UnitDefinition(name: 'Quarts (US)', symbol: 'qt', toBaseMultiplier: 0.946353),
        UnitDefinition(name: 'Pints (US)', symbol: 'pt', toBaseMultiplier: 0.473176),
        UnitDefinition(name: 'Cups (US)', symbol: 'cup', toBaseMultiplier: 0.236588),
        UnitDefinition(name: 'Fluid Ounces (US)', symbol: 'fl oz', toBaseMultiplier: 0.0295735),
        UnitDefinition(name: 'Cubic Feet', symbol: 'ft³', toBaseMultiplier: 28.3168),
      ],
    ),
    ConversionCategory(
      name: 'Speed',
      icon: Icons.speed,
      units: [
        UnitDefinition(name: 'Meters/Second', symbol: 'm/s', toBaseMultiplier: 1.0),
        UnitDefinition(name: 'Kilometers/Hour', symbol: 'km/h', toBaseMultiplier: 0.277778),
        UnitDefinition(name: 'Miles/Hour', symbol: 'mph', toBaseMultiplier: 0.44704),
        UnitDefinition(name: 'Feet/Second', symbol: 'ft/s', toBaseMultiplier: 0.3048),
        UnitDefinition(name: 'Knots', symbol: 'kn', toBaseMultiplier: 0.514444),
      ],
    ),
    ConversionCategory(
      name: 'Time',
      icon: Icons.access_time,
      units: [
        UnitDefinition(name: 'Seconds', symbol: 's', toBaseMultiplier: 1.0),
        UnitDefinition(name: 'Milliseconds', symbol: 'ms', toBaseMultiplier: 0.001),
        UnitDefinition(name: 'Minutes', symbol: 'min', toBaseMultiplier: 60.0),
        UnitDefinition(name: 'Hours', symbol: 'h', toBaseMultiplier: 3600.0),
        UnitDefinition(name: 'Days', symbol: 'd', toBaseMultiplier: 86400.0),
        UnitDefinition(name: 'Weeks', symbol: 'wk', toBaseMultiplier: 604800.0),
        UnitDefinition(name: 'Months', symbol: 'mo', toBaseMultiplier: 2629746.0),
        UnitDefinition(name: 'Years', symbol: 'yr', toBaseMultiplier: 31556952.0),
      ],
    ),
    ConversionCategory(
      name: 'Digital Storage',
      icon: Icons.storage,
      units: [
        UnitDefinition(name: 'Bytes', symbol: 'B', toBaseMultiplier: 1.0),
        UnitDefinition(name: 'Kilobytes', symbol: 'KB', toBaseMultiplier: 1024.0),
        UnitDefinition(name: 'Megabytes', symbol: 'MB', toBaseMultiplier: 1048576.0),
        UnitDefinition(name: 'Gigabytes', symbol: 'GB', toBaseMultiplier: 1073741824.0),
        UnitDefinition(name: 'Terabytes', symbol: 'TB', toBaseMultiplier: 1099511627776.0),
        UnitDefinition(name: 'Petabytes', symbol: 'PB', toBaseMultiplier: 1125899906842624.0),
      ],
    ),
  ];
}

// ============================================================================
// CONVERSION LOGIC
// ============================================================================

class UnitConverter {
  static double convert({
    required double value,
    required UnitDefinition fromUnit,
    required UnitDefinition toUnit,
    required bool isTemperature,
  }) {
    if (isTemperature) {
      return _convertTemperature(value, fromUnit.name, toUnit.name);
    }

    // Standard conversion: value -> base unit -> target unit
    final baseValue = value * fromUnit.toBaseMultiplier;
    return baseValue / toUnit.toBaseMultiplier;
  }

  static double _convertTemperature(double value, String from, String to) {
    // Convert to Celsius first
    double celsius;
    switch (from) {
      case 'Celsius':
        celsius = value;
        break;
      case 'Fahrenheit':
        celsius = (value - 32) * 5 / 9;
        break;
      case 'Kelvin':
        celsius = value - 273.15;
        break;
      default:
        return 0.0;
    }

    // Convert from Celsius to target
    switch (to) {
      case 'Celsius':
        return celsius;
      case 'Fahrenheit':
        return celsius * 9 / 5 + 32;
      case 'Kelvin':
        return celsius + 273.15;
      default:
        return 0.0;
    }
  }

  static String formatResult(double value) {
    if (value.abs() >= 1e6 || (value.abs() < 1e-3 && value != 0)) {
      return value.toStringAsExponential(6).replaceAll(RegExp(r'\.?0+e'), 'e');
    }

    String result = value.toStringAsFixed(8);
    result = result.replaceAll(RegExp(r'\.?0+$'), '');

    if (result.isEmpty || result == '-') {
      return '0';
    }

    return result;
  }
}

// ============================================================================
// MAIN APP
// ============================================================================

void main() {
  runApp(const UnitConverterApp());
}

class UnitConverterApp extends StatefulWidget {
  const UnitConverterApp({super.key});

  @override
  State<UnitConverterApp> createState() => _UnitConverterAppState();
}

class _UnitConverterAppState extends State<UnitConverterApp> {
  ThemeMode _themeMode = ThemeMode.system;

  void _toggleTheme() {
    setState(() {
      _themeMode = _themeMode == ThemeMode.light
          ? ThemeMode.dark
          : ThemeMode.light;
    });
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Unit Converter Pro',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(
          seedColor: Colors.blue,
          brightness: Brightness.light,
        ),
        useMaterial3: true,
        cardTheme: const CardThemeData(
          elevation: 0,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.all(Radius.circular(12)),
            side: BorderSide(color: Color(0xFF424242)),
          ),
        ),
      ),
      darkTheme: ThemeData(
        colorScheme: ColorScheme.fromSeed(
          seedColor: Colors.blue,
          brightness: Brightness.dark,
        ),
        useMaterial3: true,
        cardTheme: const CardThemeData(
          elevation: 0,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.all(Radius.circular(12)),
            side: BorderSide(color: Color(0xFFE0E0E0)),
          ),
        ),
      ),
      themeMode: _themeMode,
      home: UnitConverterHomePage(onThemeToggle: _toggleTheme),
    );
  }
}

// ============================================================================
// HOME PAGE
// ============================================================================

class UnitConverterHomePage extends StatefulWidget {
  final VoidCallback onThemeToggle;

  const UnitConverterHomePage({super.key, required this.onThemeToggle});

  @override
  State<UnitConverterHomePage> createState() => _UnitConverterHomePageState();
}

class _UnitConverterHomePageState extends State<UnitConverterHomePage> {
  int _selectedCategoryIndex = 0;
  int _fromUnitIndex = 0;
  int _toUnitIndex = 1;

  final TextEditingController _inputController = TextEditingController();
  String _result = '';
  String? _errorMessage;

  ConversionCategory get _currentCategory =>
      ConversionData.categories[_selectedCategoryIndex];

  @override
  void dispose() {
    _inputController.dispose();
    super.dispose();
  }

  void _onCategoryChanged(int index) {
    setState(() {
      _selectedCategoryIndex = index;
      _fromUnitIndex = 0;
      _toUnitIndex = _currentCategory.units.length > 1 ? 1 : 0;
      _performConversion();
    });
  }

  void _performConversion() {
    final inputText = _inputController.text.trim();

    if (inputText.isEmpty) {
      setState(() {
        _result = '';
        _errorMessage = null;
      });
      return;
    }

    final inputValue = double.tryParse(inputText);
    if (inputValue == null) {
      setState(() {
        _result = '';
        _errorMessage = 'Please enter a valid number';
      });
      return;
    }

    try {
      final convertedValue = UnitConverter.convert(
        value: inputValue,
        fromUnit: _currentCategory.units[_fromUnitIndex],
        toUnit: _currentCategory.units[_toUnitIndex],
        isTemperature: _currentCategory.isTemperature,
      );

      setState(() {
        _result = UnitConverter.formatResult(convertedValue);
        _errorMessage = null;
      });
    } catch (e) {
      setState(() {
        _result = '';
        _errorMessage = 'Conversion error';
      });
    }
  }

  void _swapUnits() {
    setState(() {
      final temp = _fromUnitIndex;
      _fromUnitIndex = _toUnitIndex;
      _toUnitIndex = temp;
      _performConversion();
    });
  }

  void _clearInput() {
    setState(() {
      _inputController.clear();
      _result = '';
      _errorMessage = null;
    });
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Unit Converter Pro'),
        centerTitle: true,
        elevation: 0,
        actions: [
          IconButton(
            icon: Icon(isDark ? Icons.light_mode : Icons.dark_mode),
            onPressed: widget.onThemeToggle,
            tooltip: 'Toggle theme',
          ),
        ],
      ),
      body: Column(
        children: [
          // Category selector
          Container(
            height: 100,
            padding: const EdgeInsets.symmetric(vertical: 12),
            child: ListView.builder(
              scrollDirection: Axis.horizontal,
              padding: const EdgeInsets.symmetric(horizontal: 16),
              itemCount: ConversionData.categories.length,
              itemBuilder: (context, index) {
                final category = ConversionData.categories[index];
                final isSelected = index == _selectedCategoryIndex;

                return Padding(
                  padding: const EdgeInsets.only(right: 12),
                  child: CategoryChip(
                    category: category,
                    isSelected: isSelected,
                    onTap: () => _onCategoryChanged(index),
                  ),
                );
              },
            ),
          ),

          Expanded(
            child: SingleChildScrollView(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  // From unit card
                  UnitInputCard(
                    label: 'From',
                    unit: _currentCategory.units[_fromUnitIndex],
                    allUnits: _currentCategory.units,
                    controller: _inputController,
                    onUnitChanged: (index) {
                      setState(() {
                        _fromUnitIndex = index;
                        _performConversion();
                      });
                    },
                    onValueChanged: (_) => _performConversion(),
                    errorMessage: _errorMessage,
                  ),

                  const SizedBox(height: 16),

                  // Swap and clear buttons
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      IconButton.outlined(
                        icon: const Icon(Icons.swap_vert, size: 28),
                        onPressed: _swapUnits,
                        tooltip: 'Swap units',
                      ),
                      const SizedBox(width: 16),
                      IconButton.outlined(
                        icon: const Icon(Icons.clear, size: 28),
                        onPressed: _clearInput,
                        tooltip: 'Clear',
                      ),
                    ],
                  ),

                  const SizedBox(height: 16),

                  // To unit card
                  UnitResultCard(
                    label: 'To',
                    unit: _currentCategory.units[_toUnitIndex],
                    allUnits: _currentCategory.units,
                    result: _result,
                    onUnitChanged: (index) {
                      setState(() {
                        _toUnitIndex = index;
                        _performConversion();
                      });
                    },
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

// ============================================================================
// WIDGETS
// ============================================================================

class CategoryChip extends StatelessWidget {
  final ConversionCategory category;
  final bool isSelected;
  final VoidCallback onTap;

  const CategoryChip({
    super.key,
    required this.category,
    required this.isSelected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Material(
      color: isSelected
          ? theme.colorScheme.primaryContainer
          : theme.colorScheme.surfaceContainerHighest,
      borderRadius: BorderRadius.circular(12),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(12),
        child: Container(
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(
                category.icon,
                color: isSelected
                    ? theme.colorScheme.onPrimaryContainer
                    : theme.colorScheme.onSurfaceVariant,
                size: 28,
              ),
              const SizedBox(height: 4),
              Text(
                category.name,
                style: TextStyle(
                  fontSize: 12,
                  fontWeight: isSelected ? FontWeight.w600 : FontWeight.normal,
                  color: isSelected
                      ? theme.colorScheme.onPrimaryContainer
                      : theme.colorScheme.onSurfaceVariant,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class UnitInputCard extends StatelessWidget {
  final String label;
  final UnitDefinition unit;
  final List<UnitDefinition> allUnits;
  final TextEditingController controller;
  final Function(int) onUnitChanged;
  final Function(String) onValueChanged;
  final String? errorMessage;

  const UnitInputCard({
    super.key,
    required this.label,
    required this.unit,
    required this.allUnits,
    required this.controller,
    required this.onUnitChanged,
    required this.onValueChanged,
    this.errorMessage,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Card(
      child: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              label,
              style: theme.textTheme.titleMedium?.copyWith(
                fontWeight: FontWeight.w600,
                color: theme.colorScheme.primary,
              ),
            ),
            const SizedBox(height: 16),

            // Unit selector
            UnitDropdown(
              selectedUnit: unit,
              allUnits: allUnits,
              onChanged: onUnitChanged,
            ),

            const SizedBox(height: 16),

            // Input field
            TextField(
              controller: controller,
              keyboardType: const TextInputType.numberWithOptions(decimal: true),
              style: theme.textTheme.headlineSmall,
              decoration: InputDecoration(
                hintText: 'Enter value',
                errorText: errorMessage,
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(8),
                ),
                contentPadding: const EdgeInsets.symmetric(
                  horizontal: 16,
                  vertical: 16,
                ),
                suffixText: unit.symbol,
                suffixStyle: theme.textTheme.titleMedium?.copyWith(
                  color: theme.colorScheme.onSurfaceVariant,
                ),
              ),
              inputFormatters: [
                FilteringTextInputFormatter.allow(RegExp(r'[0-9.-]')),
              ],
              onChanged: onValueChanged,
            ),
          ],
        ),
      ),
    );
  }
}

class UnitResultCard extends StatelessWidget {
  final String label;
  final UnitDefinition unit;
  final List<UnitDefinition> allUnits;
  final String result;
  final Function(int) onUnitChanged;

  const UnitResultCard({
    super.key,
    required this.label,
    required this.unit,
    required this.allUnits,
    required this.result,
    required this.onUnitChanged,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Card(
      child: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              label,
              style: theme.textTheme.titleMedium?.copyWith(
                fontWeight: FontWeight.w600,
                color: theme.colorScheme.primary,
              ),
            ),
            const SizedBox(height: 16),

            // Unit selector
            UnitDropdown(
              selectedUnit: unit,
              allUnits: allUnits,
              onChanged: onUnitChanged,
            ),

            const SizedBox(height: 16),

            // Result display
            Container(
              width: double.infinity,
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 20),
              decoration: BoxDecoration(
                color: theme.colorScheme.primaryContainer.withValues(alpha: 0.3),
                borderRadius: BorderRadius.circular(8),
                border: Border.all(
                  color: theme.colorScheme.primary.withValues(alpha: 0.2),
                  width: 2,
                ),
              ),
              child: Row(
                children: [
                  Expanded(
                    child: Text(
                      result.isEmpty ? '—' : result,
                      style: theme.textTheme.headlineSmall?.copyWith(
                        fontWeight: FontWeight.w600,
                        color: theme.colorScheme.onSurface,
                      ),
                    ),
                  ),
                  Text(
                    unit.symbol,
                    style: theme.textTheme.titleMedium?.copyWith(
                      color: theme.colorScheme.onSurfaceVariant,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class UnitDropdown extends StatelessWidget {
  final UnitDefinition selectedUnit;
  final List<UnitDefinition> allUnits;
  final Function(int) onChanged;

  const UnitDropdown({
    super.key,
    required this.selectedUnit,
    required this.allUnits,
    required this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final selectedIndex = allUnits.indexOf(selectedUnit);

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12),
      decoration: BoxDecoration(
        border: Border.all(color: theme.colorScheme.outline),
        borderRadius: BorderRadius.circular(8),
      ),
      child: DropdownButton<int>(
        value: selectedIndex,
        isExpanded: true,
        underline: const SizedBox(),
        items: allUnits.asMap().entries.map((entry) {
          return DropdownMenuItem<int>(
            value: entry.key,
            child: Text(
              '${entry.value.name} (${entry.value.symbol})',
              style: theme.textTheme.bodyLarge,
            ),
          );
        }).toList(),
        onChanged: (index) {
          if (index != null) {
            onChanged(index);
          }
        },
      ),
    );
  }
}
