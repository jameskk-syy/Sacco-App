import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_spinkit/flutter_spinkit.dart';
import 'package:login_sinup_ui/bloc/savings/statement/bloc/savings_bloc.dart';
import 'package:login_sinup_ui/core/httpInterceptor/shared_data.dart';
import 'package:login_sinup_ui/data/responses/saving_min_response.dart';
import 'package:login_sinup_ui/pages/savings/statement/fullstatement/fullstatement.dart';
import 'package:login_sinup_ui/pages/transfer_money.dart';
import 'package:login_sinup_ui/theme.dart/theme.dart';

class MiniStatementPage extends StatefulWidget {
  const MiniStatementPage({super.key});

  @override
  State<MiniStatementPage> createState() => _MiniStatementPageState();
}

class _MiniStatementPageState extends State<MiniStatementPage> {
  final SavingsBloc _savingsBloc = SavingsBloc();
  Map<String, String> userData = {};

  @override
  void initState() {
    super.initState();
    getUserData();
  }

  void getUserData() async {
    userData = await UserData.getUserData();
    if (userData.isNotEmpty) {
      _savingsBloc.add(
        SavingsInitialEvent(phoneNumber: userData['phoneNumber'] ?? ''),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 2,
      child: Scaffold(
        backgroundColor: Colors.white,
        appBar: AppBar(
          backgroundColor: orange_color,
          title: const Text(
            "Savings Statements",
            style: TextStyle(color: Colors.white),
          ),
          iconTheme: const IconThemeData(color: Colors.white),
          leading: IconButton.outlined(
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => const TransferMoney()),
              );
            },
            icon: const Icon(Icons.arrow_back_ios_new),
          ),
          bottom: const TabBar(
            tabs: [Tab(text: 'Mini Statement'), Tab(text: 'Full Statement')],
            indicatorColor: Colors.white,
            labelColor: Colors.white,
            unselectedLabelColor: Colors.white70,
          ),
        ),
        body: TabBarView(
          children: [
            BlocConsumer<SavingsBloc, SavingsState>(
              bloc: _savingsBloc,
              listenWhen: (previous, current) => current is SavingActionState,
              buildWhen: (previous, current) => current is! SavingActionState,
              listener: (context, state) {},
              builder: (context, state) {
                if (state is SavingsLoadingState) {
                  return _loadingWidget("Please wait, while loading...");
                } else if (state is SavingsLoadedState) {
                  if (state.entries.isEmpty) {
                    return Center(child: Text("No data found"));
                  }
                  return Column(
                    children: [Expanded(child: statementList(state.entries))],
                  );
                } else if (state is SavingsErrorState) {
                  return Center(child: Text("No data available"));
                } else {
                  return Center(child: Text("No data available"));
                }
              },
            ),
            const FullStatementWidget(),
          ],
        ),
      ),
    );
  }

  Widget _loadingWidget(String message) {
    return Center(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          SpinKitThreeInOut(color: orange_color, size: 50.0),
          const SizedBox(height: 16),
          Text(
            message,
            style: TextStyle(
              fontSize: 14,
              fontWeight: FontWeight.w500,
              color: Colors.grey[700],
            ),
          ),
        ],
      ),
    );
  }

  Widget statementList(List<MiniStatementEntry> statements) {
    return ListView.separated(
      padding: const EdgeInsets.symmetric(vertical: 0),
      itemCount: statements.length,
      separatorBuilder:
          (context, index) => Padding(
            padding: const EdgeInsets.all(0.0),
            child: const Divider(height: 0, color: Colors.white),
          ),
      itemBuilder: (BuildContext context, int index) {
        final item = statements[index];
        return ministatementCard(item);
      },
    );
  }

  Widget ministatementCard(MiniStatementEntry item) {
    String rawBalance = item.amount.toString();
    double parsedBalance = double.tryParse(rawBalance) ?? 0.0;
    String amount = parsedBalance.abs().toStringAsFixed(2);

    return Container(
      width: double.infinity,
      color: gray_color,
      margin: EdgeInsets.only(bottom: 10,right: 5, left: 5),
      padding: const EdgeInsets.symmetric(horizontal: 12.0, vertical: 30),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    "Amount",
                    style: TextStyle(fontWeight: FontWeight.bold, fontSize: 13),
                  ),
                  const SizedBox(height: 2),
                  Text(amount, style: const TextStyle(fontSize: 13)),
                ],
              ),
              Text(
                item.date,
                style: TextStyle(color: Colors.grey[600], fontSize: 12),
              ),
            ],
          ),
          const SizedBox(height: 6),
          const Text(
            "Description",
            style: TextStyle(fontWeight: FontWeight.bold, fontSize: 13),
          ),
          const SizedBox(height: 2),
          Text(item.description, style: const TextStyle(fontSize: 13)),
        ],
      ),
    );
  }
}
