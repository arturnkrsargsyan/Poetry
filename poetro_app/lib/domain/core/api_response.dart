import 'package:fpdart/fpdart.dart';
import 'package:poetro_app/domain/core/api_exception.dart';

typedef ApiResponse<T> = Either<ApiException, T>;
