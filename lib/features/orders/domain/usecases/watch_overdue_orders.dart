import 'package:helper_today/core/usecases/usecase.dart';
import 'package:helper_today/features/orders/domain/entities/order_entity.dart';
import 'package:helper_today/features/orders/domain/repositories/order_repository.dart';
import 'package:injectable/injectable.dart';

@injectable
class WatchOverdueOrders implements StreamUseCase<List<OrderEntity>, NoParams> {
  const WatchOverdueOrders(this._repository);
  final OrderRepository _repository;

  @override
  Stream<List<OrderEntity>> call(NoParams params) =>
      _repository.watchOverdue();
}
