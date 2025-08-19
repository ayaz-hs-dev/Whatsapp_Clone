import 'package:wapp/features/status/domain/entities/status_entity.dart';
import 'package:wapp/features/status/domain/repository/status_repository.dart';

class GetStatusesUseCase {
  final StatusRepository repository;

  const GetStatusesUseCase({required this.repository});

  Stream<List<StatusEntity>> call(StatusEntity status) {
    return repository.getStatuses(status);
  }
}
