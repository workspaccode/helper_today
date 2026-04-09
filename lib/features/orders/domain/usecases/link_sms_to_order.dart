import 'package:helper_today/core/usecases/usecase.dart';
import 'package:helper_today/features/orders/domain/repositories/order_repository.dart';
import 'package:injectable/injectable.dart';

class LinkSmsParams {
  const LinkSmsParams({required this.orderId, required this.smsId});
  final int orderId;
  final int smsId;
}

@injectable
class LinkSmsToOrder implements UseCase<void, LinkSmsParams> {
  const LinkSmsToOrder(this._repository);
  final OrderRepository _repository;

  @override
  Future<void> call(LinkSmsParams params) =>
      _repository.linkSms(params.orderId, params.smsId);
}
