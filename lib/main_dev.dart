import 'package:localcredential/domain/credential_repository.dart';
import 'package:localcredential/domain/fake_credential_repository.dart';
import 'package:localcredential/ui/credential/view_model/credentials_view_model.dart';
import 'package:provider/provider.dart';
import 'package:provider/single_child_widget.dart';
import 'main_common.dart';

List<SingleChildWidget> get devProviders {
  return [
    Provider<CredentialRepository>(create: (_) => FakeCredentialRepository()),
    ChangeNotifierProvider<CredentialsViewModel>(
      create: (context) =>
          CredentialsViewModel(context.read<CredentialRepository>())..load(),
    ),
  ];
}

void main() {
  mainCommon(devProviders);
}
