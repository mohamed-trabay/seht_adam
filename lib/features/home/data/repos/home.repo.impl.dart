import 'package:dartz/dartz.dart';
import 'package:dio/dio.dart';
import 'package:unique_supplement/core/errors/failures.dart';
import 'package:unique_supplement/core/utiles/api_service.dart';
import 'package:unique_supplement/core/utiles/local_storage_service.dart';
import 'package:unique_supplement/features/home/data/models/product_model/product_model.dart';
import 'package:unique_supplement/features/home/data/repos/home_repo.dart';

class HomeRepoImpl implements HomeRepo {
  final ApiService apiService;

  HomeRepoImpl({required this.apiService});

  @override
  Future<Either<Failure, List<ProductModel>>> fetchNewestProduct() async {
    try {
      final languageCode = await LocalStorageService.loadLanguage();

      var data = await apiService.get(
        endpoint: 'products',
        queryParams: {
          'per_page': 15,
          'orderby': 'date',
          'order': 'desc',
          'lang': languageCode,
        },
      );

      List<ProductModel> products =
          data
              .map<ProductModel>((item) => ProductModel.fromJson(item))
              .toList();

      return right(products);
    } catch (e) {
      if (e is DioException) {
        return left(ServerFailure.fromDioError(e));
      }
      return left(ServerFailure(errMessage: e.toString()));
    }
  }
}
