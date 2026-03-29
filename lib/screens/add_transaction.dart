import 'package:first_flutter_project/data/model/transaction_model.dart';
import 'package:first_flutter_project/forms/radio_form_field.dart';
import 'package:first_flutter_project/screens/success_screen.dart';
import 'package:first_flutter_project/screens/transactions_screen.dart';
import 'package:first_flutter_project/services/transaction_service.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import '../configs/size_config.dart';

class AddTransaction extends StatefulWidget {
  const AddTransaction({super.key});

  @override
  State<AddTransaction> createState() => _AddTransactionState();
}

class _AddTransactionState extends State<AddTransaction> {
  final TransactionService _transactionService = TransactionService();
  bool isExpense = false;

  final titleController = TextEditingController();
  final amountController = TextEditingController();
  final dateController = TextEditingController();

  final _formKey = GlobalKey<FormState>();

  Future<void> _pickDate(BuildContext context) async {
    DateTime? date = await showDatePicker(
    context: context,
    initialDate: DateTime.now(),
    firstDate: DateTime(1950),
    lastDate: DateTime(2100)
    );

    if( date != null ) {
      dateController.text = date.toString();
    }
  }

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Padding(
                padding:
                    EdgeInsets.symmetric(horizontal: SizeConfig.blockWidth * 5),
                child: Column(
                  children: [
                    Row(
                      children: [
                        IconButton(
                            onPressed: () {
                              Navigator.pop(
                                  context,
                                  MaterialPageRoute(
                                      builder: (context) => Transactions()));
                            },
                            icon: Icon(Icons.arrow_back_ios)),
                        SizedBox(
                          width: SizeConfig.blockWidth * 16,
                        ),
                        Text(
                          "Add Transaction",
                          style: TextStyle(
                              fontWeight: FontWeight.bold,
                              fontSize: SizeConfig.blockWidth * 5),
                        ),
                      ],
                    ),
                    SizedBox(height: SizeConfig.blockHeight * 2),
                    Form(
                        key: _formKey,
                        autovalidateMode: AutovalidateMode.onUserInteraction,
                        child: Column(
                          children: [
                            SwitchListTile(
                                title: Text('Expense'),
                                value: isExpense, onChanged: (value) {
                              setState(() {
                                isExpense = !isExpense;
                              });
                            }),
                            TextFormField(
                              controller: titleController,
                              decoration: InputDecoration(
                                  label: Text.rich(
                                    TextSpan(
                                      text: "Title",
                                      children: [
                                        TextSpan(
                                          text: " *",
                                          style: TextStyle( color: Colors.red)
                                        )
                                      ]
                                    )
                                  ),
                                  hintText: "Please enter title",
                                  border: UnderlineInputBorder(),
                                  prefixIcon: Icon( Icons.person)
                              ),
                              keyboardType: TextInputType.text,
                              maxLength: 5,
                              inputFormatters: [
                                LengthLimitingTextInputFormatter(5)
                              ],
                              validator: ( value ) {
                                if ( value == null || value.isEmpty ) {
                                  return "Title is Required";
                                }
                                return null;
                              },
                            ),
                            TextFormField(
                              controller: amountController,
                              decoration: InputDecoration(
                                  label: Text.rich(
                                      TextSpan(
                                          text: "Amount",
                                          children: [
                                            TextSpan(
                                                text: " *",
                                                style: TextStyle( color: Colors.red)
                                            )
                                          ]
                                      )
                                  ),
                                  hintText: "Please enter your amount",
                                  border: UnderlineInputBorder(),
                                  prefixIcon: Icon( Icons.money)
                              ),
                              keyboardType: TextInputType.number,
                              inputFormatters: [
                                FilteringTextInputFormatter.allow(
                                    RegExp(r'^\d+\.?\d{0,2}')
                                ),

                              ],
                              validator: ( value ) {
                                if ( value == null || value.isEmpty ) {
                                  return "Amount is Required";
                                }
                                return null;
                              },
                            ),
                            TextFormField(
                              controller: dateController,
                              readOnly: true,
                              onTap: () => _pickDate(context),
                              decoration: InputDecoration(
                                  label: Text.rich(
                                      TextSpan(
                                          text: "Date",
                                          children: [
                                            TextSpan(
                                                text: " *",
                                                style: TextStyle( color: Colors.red)
                                            )
                                          ]
                                      )
                                  ),
                                  hintText: "Please select a transaction date",
                                  border: UnderlineInputBorder(),
                                  prefixIcon: Icon( Icons.calendar_month)
                              ),
                              validator: ( value ) {
                                if ( value == null || value.isEmpty ) {
                                  return "Date is Required";
                                }
                                return null;
                              },
                            ),
                          ],
                        )),
          
          
                    SizedBox( height: 10,),
                    ElevatedButton(
                        onPressed: () {
                          if( _formKey.currentState!.validate()) {
                            print( "Validation success");
                            TransactionModel data = TransactionModel(
                                id: -1,
                                iconName: 'cart',
                                title: titleController.value.text,
                                date: DateTime.parse(dateController.value.text),
                                amount: double.tryParse(amountController.value.text) ?? 0.00,
                                isExpense: isExpense
                            );
                            _transactionService.createTransaction(data);
                          } else {
                          }
                          setState(() {});
          
                        }, child: Text("Submit")
                    ),
                  ],
                ),
              )
            ],
          ),
        ),
      ),
    );
  }

  @override
  void dispose() {
    // TODO: implement dispose
    titleController.dispose();
    amountController.dispose();
    dateController.dispose();
    super.dispose();
  }
}
