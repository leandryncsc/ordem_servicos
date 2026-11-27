import 'package:fpdart/fpdart.dart';
import 'package:share_plus/share_plus.dart';

import 'helpers/params.dart';
import 'i_share_service.dart';

class ShareService implements IShareService {
  const ShareService();

  @override
  Future<Unit> shareFiles(ShareFilesParam param) async {
    final xFiles = param.filesPath.map((path) => XFile(path)).toList();
    await Share.shareXFiles(xFiles, text: param.message);
    return unit;
  }
}
