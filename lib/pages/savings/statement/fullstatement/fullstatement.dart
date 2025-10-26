import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_spinkit/flutter_spinkit.dart';
import 'package:login_sinup_ui/bloc/savings/statement/bloc/savings_bloc.dart';
import 'package:login_sinup_ui/core/httpInterceptor/shared_data.dart';
import 'package:login_sinup_ui/theme.dart/theme.dart';
import 'package:top_snackbar/top_snackbar.dart';

class FullStatementWidget extends StatefulWidget {
  const FullStatementWidget({super.key});

  @override
  State<FullStatementWidget> createState() => _FullStatementWidgetState();
}

class _FullStatementWidgetState extends State<FullStatementWidget> {
  final SavingsBloc _savingsBloc = SavingsBloc();
  Map<String, String> userData = {};

  void downloadFullStatement() async {
    userData = await UserData.getUserData();
    _savingsBloc.add(
      SavingFullStatementEvent(phoneNumber: userData['phoneNumber'] ?? ''),
    );
  }

  @override
  void dispose() {
    _savingsBloc.close();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<SavingsBloc, SavingsState>(
      bloc: _savingsBloc,

      listenWhen:
          (previous, current) =>
              current is SavingsErrorState || current is SavingsErrorStatesFull,
      listener: (context, state) {
        if (state is SavingsErrorState || state is SavingsErrorStatesFull) {
          final msg = (state as dynamic).message;
          CustomTopSnackbar.show(
            context,
            msg,
            leadingIcon: Icons.error,
            backgroundColor: Colors.red,
          );
        }
      },

      buildWhen:
          (previous, current) =>
              current is SavingsInitial ||
              current is SavingsLoadingState ||
              current is SavingsLoadedsState ||
              current is SavingsErrorState ||
              current is SavingsErrorStatesFull,

      builder: (context, state) {
        if (state is SavingsLoadingState) {
          return Center(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                SpinKitThreeInOut(color: orange_color, size: 50.0),
                const SizedBox(height: 16),
                Text(
                  "Please wait, while downloading statement...",
                  style: TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.w500,
                    color: Colors.grey[700],
                  ),
                ),
              ],
            ),
          );
        } else if (state is SavingsLoadedsState) {
          WidgetsBinding.instance.addPostFrameCallback((_) {
            CustomTopSnackbar.show(
              context,
              "full statement sent to  your email address",
              leadingIcon: Icons.thumb_up,
              backgroundColor: Colors.green,
            );
          });
          return downloadStatement();
        } else if (state is SavingsErrorState ||
            state is SavingsErrorStatesFull) {
          final msg = (state as dynamic).message;
          return Center(
            child: Text(
              msg,
              style: const TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.bold,
                color: Colors.red,
              ),
            ),
          );
        }

        return downloadStatement();
      },
    );
  }

  Widget downloadStatement() {
    return Scaffold(
      body: Column(
        children: [
          const SizedBox(height: 30),
          Padding(
            padding: const EdgeInsets.all(16.0),
            child: ElevatedButton.icon(
              onPressed: () => downloadFullStatement(),
              icon: const Icon(Icons.download),
              label: const Text("Download Full Mini Statement"),
              style: ElevatedButton.styleFrom(
                backgroundColor: orange_color,
                foregroundColor: Colors.white,
                minimumSize: const Size(double.infinity, 48),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
