import 'dart:io';
import 'package:dio/dio.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../domain/usecases/get_categories_usecase.dart';
import '../../domain/usecases/create_category_usecase.dart';
import '../../domain/usecases/update_category_usecase.dart';
import '../../domain/usecases/delete_category_usecase.dart';

import 'category_event.dart';
import 'category_state.dart';

class CategoryBloc extends Bloc<CategoryEvent, CategoryState> {
  final GetCategoriesUseCase _getCategoriesUseCase;
  final CreateCategoryUseCase _createCategoryUseCase;
  final UpdateCategoryUseCase _updateCategoryUseCase;
  final DeleteCategoryUseCase _deleteCategoryUseCase;

  CategoryBloc({
    required GetCategoriesUseCase getCategoriesUseCase,
    required CreateCategoryUseCase createCategoryUseCase,
    required UpdateCategoryUseCase updateCategoryUseCase,
    required DeleteCategoryUseCase deleteCategoryUseCase,
  }) : _getCategoriesUseCase = getCategoriesUseCase,
       _createCategoryUseCase = createCategoryUseCase,
       _updateCategoryUseCase = updateCategoryUseCase,
       _deleteCategoryUseCase = deleteCategoryUseCase,
       super(CategoryInitial()) {
    on<LoadCategories>(_onLoadCategories);
    on<RefreshCategories>(_onRefreshCategories);
    on<CreateCategory>(_onCreateCategory);
    on<UpdateCategory>(_onUpdateCategory);
    on<DeleteCategory>(_onDeleteCategory);
  }

  Future<void> _onLoadCategories(
    LoadCategories event,
    Emitter<CategoryState> emit,
  ) async {
    emit(CategoryLoading());
    await _fetchData(emit);
  }

  Future<void> _onRefreshCategories(
    RefreshCategories event,
    Emitter<CategoryState> emit,
  ) async {
    await _fetchData(emit);
  }

  Future<void> _onCreateCategory(
    CreateCategory event,
    Emitter<CategoryState> emit,
  ) async {
    try {
      await _createCategoryUseCase(event.request);
      await _fetchData(emit);
    } catch (e) {
      emit(CategoryError(_mapErrorToMessage(e)));
    }
  }

  Future<void> _onUpdateCategory(
    UpdateCategory event,
    Emitter<CategoryState> emit,
  ) async {
    try {
      await _updateCategoryUseCase(event.id, event.request);
      await _fetchData(emit);
    } catch (e) {
      emit(CategoryError(_mapErrorToMessage(e)));
    }
  }

  Future<void> _onDeleteCategory(
    DeleteCategory event,
    Emitter<CategoryState> emit,
  ) async {
    try {
      await _deleteCategoryUseCase(event.id);
      await _fetchData(emit);
    } catch (e) {
      emit(CategoryError(_mapErrorToMessage(e)));
    }
  }

  Future<void> _fetchData(Emitter<CategoryState> emit) async {
    try {
      final categories = await _getCategoriesUseCase();
      emit(CategoryLoaded(categories));
    } catch (e) {
      emit(CategoryError(_mapErrorToMessage(e)));
    }
  }

  String _mapErrorToMessage(dynamic error) {
    if (error is DioException) {
      if (error.type == DioExceptionType.connectionTimeout ||
          error.type == DioExceptionType.receiveTimeout) {
        return 'Connection timed out. Please try again.';
      }
      if (error.error is SocketException) {
        return 'No internet connection. Please check your network.';
      }

      final response = error.response;
      if (response != null) {
        switch (response.statusCode) {
          case 401:
            return 'Unauthorized. Please login again.';
          case 422:
            final data = response.data;
            if (data is Map && data.containsKey('message')) {
              return data['message'].toString();
            } else if (data is Map && data.containsKey('errors')) {
              final errors = data['errors'] as Map<String, dynamic>;
              if (errors.isNotEmpty) {
                return errors.values.first[0].toString();
              }
            }
            return 'Validation failed. Please check your input.';
          case 500:
            return 'Server error. Please try again later.';
          default:
            return 'An unexpected error occurred (${response.statusCode}).';
        }
      }
    }
    return 'An unexpected error occurred.';
  }
}
