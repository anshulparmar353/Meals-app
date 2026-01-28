import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_riverpod/legacy.dart';

import 'package:meals_app/providers/meals_provider.dart';

enum Filter { glutenFree, lactoseFree, vegitarien, vegan }

class FiltersNotifierProvider extends StateNotifier<Map<Filter, bool>> {
  FiltersNotifierProvider()
    : super({
        Filter.glutenFree: false,
        Filter.lactoseFree: false,
        Filter.vegitarien: false,
        Filter.vegan: false,
      });

  // void setFilters(Map<Filter, bool> choosenfilter) {
  //   state = choosenfilter;
  // }

  void setFilter(Filter filter, bool isActive) {
    state = {...state, filter: isActive};
  }
}

final filterProvider =
    StateNotifierProvider<FiltersNotifierProvider, Map<Filter, bool>>(
      (ref) => FiltersNotifierProvider(),
    );

final filterMealsProvider = Provider((ref) {
  final meals = ref.watch(mealsProvider);
  final activeFilters = ref.watch(filterProvider);
  return meals.where((meal) {
    if (activeFilters[Filter.glutenFree]! && !meal.isGlutenFree) {
      return false;
    }

    if (activeFilters[Filter.lactoseFree]! && !meal.isLactoseFree) {
      return false;
    }

    if (activeFilters[Filter.vegitarien]! && !meal.isVegetarian) {
      return false;
    }

    if (activeFilters[Filter.vegan]! && !meal.isVegan) {
      return false;
    }
    return true;
  }).toList();
});
