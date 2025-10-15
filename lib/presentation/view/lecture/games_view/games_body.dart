import 'package:eazifly/core/extensions/num_extentions.dart';
import 'package:eazifly/domain/entities/get_games_entity.dart';
import 'package:eazifly/presentation/view/lecture/games_view/widgets/i_frame_widget.dart';
import 'package:flutter/material.dart';

class GamesBody extends StatelessWidget {
  final GetGamesEntity? getGamesEntity;
  final ScrollController scrollController;

  const GamesBody({
    super.key,
    this.getGamesEntity,
    required this.scrollController,
  });

  @override
  Widget build(BuildContext context) {
    return ListView.separated(
      physics: const BouncingScrollPhysics(),
      controller: scrollController,
      itemBuilder: (context, index) {
        final item = getGamesEntity?.data?[index];

        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              item?.title ?? "",
              style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            10.ph,
            if (item?.iframeUrl != null)
              HtmlIframeWidget(iframeUrl: item!.iframeUrl!),
          ],
        );
      },
      separatorBuilder: (context, index) => 20.ph,
      itemCount: getGamesEntity?.data?.length ?? 0,
    );
  }
}
