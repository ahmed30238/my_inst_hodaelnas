import 'package:eazifly/data/models/games/get_games_model.dart';
import 'package:eazifly/domain/entities/base_entity/paginated_response_entity.dart';

class GetGamesCategoriesEntity extends PaginatedResponseEntity {
  List<GamesModel>? data;

  GetGamesCategoriesEntity({
    this.data,
    super.links,
    super.message,
    super.meta,
    super.status,
  });
}
