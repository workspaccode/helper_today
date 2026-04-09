import 'package:helper_today/core/usecases/usecase.dart';
import 'package:helper_today/features/orders/domain/repositories/order_repository.dart';
import 'package:injectable/injectable.dart';

@injectable
class DeleteOrder implements UseCase<void, int> {
  const DeleteOrder(this._repository);
  final OrderRepository _repository;

  @override
  Future<void> call(int params) => _repository.delete(params);
}
