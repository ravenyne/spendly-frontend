import '../../data/models/category_request_model.dart';

abstract class CategoryEvent {}

class LoadCategories extends CategoryEvent {}

class RefreshCategories extends CategoryEvent {}

class CreateCategory extends CategoryEvent {
  final CategoryRequestModel request;

  CreateCategory(this.request);
}

class UpdateCategory extends CategoryEvent {
  final int id;
  final CategoryRequestModel request;

  UpdateCategory({required this.id, required this.request});
}

class DeleteCategory extends CategoryEvent {
  final int id;

  DeleteCategory(this.id);
}
