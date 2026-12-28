
import 'package:flutter/material.dart';
import 'package:nicename/generated/l10n.dart';
import 'package:nicename/pl/private/private_webview.dart';

class PrivateDialog extends StatefulWidget {
  const PrivateDialog({Key? key}) : super(key: key);

  @override
  State<StatefulWidget> createState() => PrivateDialogState();
}

class PrivateDialogState extends State<PrivateDialog> {
  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      child: Column(
        children: <Widget>[
          Text(S.of(context).privateContent),
          ElevatedButton(
            child: Text("《" + S.of(context).privateTitle + "》",
                style: const TextStyle(
                  decoration: TextDecoration.underline,
                )
            ),
            onPressed: () {
              Navigator.push(context, MaterialPageRoute(builder: (context) => const PrivateWebviewPage()));
            },
          ),
        ],
      ),
    );
  }
}