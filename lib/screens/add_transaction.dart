import 'package:first_flutter_project/forms/radio_form_field.dart';
import 'package:first_flutter_project/screens/success_screen.dart';
import 'package:first_flutter_project/screens/transactions_screen.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import '../configs/size_config.dart';

class AddTransaction extends StatefulWidget {
  const AddTransaction({super.key});

  @override
  State<AddTransaction> createState() => _AddTransactionState();
}

class _AddTransactionState extends State<AddTransaction> {
  // bool isExpense = true;
  String? selectedCategory = "";
  final List<DropdownMenuItem<String>> categories = <DropdownMenuItem<String>>[
    const DropdownMenuItem( value: "", child: Text("Select Category")),
    const DropdownMenuItem( value: "shopping", child: Text("Shopping")),
    const DropdownMenuItem( value: "medicine", child: Text("Medicine")),
  ];

  String submission = "No Errors";
  bool showPassword = false;
  String gender = "M";
  bool termsAndConditions = false;
  bool active = false;

  final firstNameController = TextEditingController();
  final lastNameController = TextEditingController();
  final passwordController = TextEditingController();
  final emailController = TextEditingController();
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
                            TextFormField(
                              controller: firstNameController,
                              decoration: InputDecoration(
                                  label: Text.rich(
                                    TextSpan(
                                      text: "First Name",
                                      children: [
                                        TextSpan(
                                          text: " *",
                                          style: TextStyle( color: Colors.red)
                                        )
                                      ]
                                    )
                                  ),
                                  hintText: "Please enter your first name",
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
                                  return "First Name is Required";
                                }
                                return null;
                              },
                            ),
                            TextFormField(
                              controller: lastNameController,
                              maxLength: 5,
                              decoration: InputDecoration(
                                  labelText: 'Last Name',
                                  hintText: "Please enter your last name",
                                  border: UnderlineInputBorder(),
                                  prefixIcon: Icon( Icons.person)
                              ),
                              keyboardType: TextInputType.text,
                            ),
                            TextFormField(
                              controller: passwordController,
                              decoration: InputDecoration(
                                  labelText: 'Password',
                                  hintText: "Please enter your password",
                                  border: UnderlineInputBorder(),
                                  prefixIcon: Icon( Icons.key),
                                  suffixIcon: IconButton(
                                    icon: Icon( Icons.remove_red_eye) , onPressed: () {
                                    setState(() {
                                      showPassword = !showPassword;
                                    });
                                  },
                                  )
                              ),
                              keyboardType: TextInputType.text,
                              obscureText: !showPassword,
                            ),
                            DropdownButtonFormField(
                                value: selectedCategory,
                                decoration: InputDecoration(
                                    label: Text.rich(
                                        TextSpan(
                                            text: "Category",
                                            children: [
                                              TextSpan(
                                                  text: " *",
                                                  style: TextStyle( color: Colors.red)
                                              )
                                            ]
                                        )
                                    ),
                                    hintText: "Please enter your first name",
                                    border: UnderlineInputBorder(),
                                    prefixIcon: Icon( Icons.person)
                                ),
                                validator: ( value ) {
                                  if ( value == null || value.isEmpty ) {
                                    return "Category is required";
                                  }
                                  return null;
                                },
                                items: categories,
                                onChanged: ( value ) {
                                  setState(() {
                                    selectedCategory = value;
                                });
                            }),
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
                            RadioFormField(
                                title: "Gender",
                                options: ["Male" ,"Female"],
                                onChanged: (value) {
                                  setState(() {
                                    gender = value!;
                                  });
                                },
                                validator: ( value ) {
                                  if ( value == null || value.isEmpty ) {
                                    return "Gender is Required";
                                  }
                                  return null;
                                }
                            ),
                            Text("Selected gender is $gender"),
                            CheckboxListTile(
                                title: Text('Accept Terms and Conditions'),
                                value: termsAndConditions,
                                onChanged: (value) {
                                  setState(() {
                                    termsAndConditions = !termsAndConditions;
                                  });
                                }
                            ),
                            SwitchListTile(
                                title: Text('User Active'),
                                value: active, onChanged: (value) {
                                  setState(() {
                                    active = !active;
                                  });
                            }),

                            Text("Selected terms $termsAndConditions"),
                          ],
                        )),
          
          
                    SizedBox( height: 10,),
                    ElevatedButton(
                        onPressed: () {
                          if( _formKey.currentState!.validate()) {
                            print( "Validation success");
                            submission = "Validated";
                          } else {
                            submission = "Error";
                          }
                          setState(() {});
          
                        }, child: Text("Submit")
                    ),
                    SizedBox( height: 10,),
                    Text("$submission")
                    // Container(
                    //   padding: const EdgeInsets.all(4),
                    //   decoration: BoxDecoration(
                    //       color: Colors.white,
                    //       borderRadius: BorderRadius.circular(30),
                    //       border: Border.all(
                    //         color: Colors.grey.shade300,
                    //         width: 2,
                    //       )),
                    //   child: Row(
                    //     children: [
                    //       Expanded(
                    //         child: GestureDetector(
                    //           onTap: () => setState(() => isExpense = true),
                    //           child: Container(
                    //             padding: const EdgeInsets.symmetric(vertical: 12),
                    //             decoration: BoxDecoration(
                    //               color: isExpense
                    //                   ? Colors.pinkAccent
                    //                   : Colors.transparent,
                    //               borderRadius: BorderRadius.circular(30),
                    //             ),
                    //             child: Center(
                    //               child: Text(
                    //                 "Expense",
                    //                 style: TextStyle(
                    //                   color:
                    //                       isExpense ? Colors.white : Colors.black,
                    //                   fontWeight: FontWeight.w600,
                    //                 ),
                    //               ),
                    //             ),
                    //           ),
                    //         ),
                    //       ),
                    //       Expanded(
                    //         child: GestureDetector(
                    //           onTap: () => setState(() => isExpense = false),
                    //           child: Container(
                    //             padding: const EdgeInsets.symmetric(vertical: 12),
                    //             decoration: BoxDecoration(
                    //               color: !isExpense
                    //                   ? Colors.greenAccent
                    //                   : Colors.transparent,
                    //               borderRadius: BorderRadius.circular(30),
                    //             ),
                    //             child: Center(
                    //               child: Text(
                    //                 "Income",
                    //                 style: TextStyle(
                    //                   color: !isExpense
                    //                       ? Colors.white
                    //                       : Colors.black,
                    //                   fontWeight: FontWeight.w600,
                    //                 ),
                    //               ),
                    //             ),
                    //           ),
                    //         ),
                    //       ),
                    //     ],
                    //   ),
                    // ),
                    // SizedBox(height: SizeConfig.blockHeight * 3),
                    // Container(
                    //   width: double.infinity,
                    //   padding: EdgeInsets.symmetric(vertical: 20),
                    //   decoration: BoxDecoration(
                    //     color: Colors.grey.shade100,
                    //     borderRadius: BorderRadius.circular(12),
                    //   ),
                    //   child: Center(
                    //     child: Text(
                    //       "\$0.00",
                    //       style: TextStyle(
                    //         fontSize: SizeConfig.blockWidth * 8,
                    //         fontWeight: FontWeight.bold,
                    //         color: Colors.grey.shade700,
                    //       ),
                    //     ),
                    //   ),
                    // ),
                    // SizedBox(height: SizeConfig.blockHeight * 3),
                    // Align(
                    //   alignment: Alignment.centerLeft,
                    //   child: Text(
                    //     "Category",
                    //     style: TextStyle(
                    //       fontWeight: FontWeight.bold,
                    //       fontSize: SizeConfig.blockWidth * 5,
                    //     ),
                    //   ),
                    // ),
                    // SizedBox(height: SizeConfig.blockHeight * 2),
                    // Container(
                    //   padding: EdgeInsets.symmetric(horizontal: 15, vertical: 12),
                    //   decoration: BoxDecoration(
                    //     border: Border.all(color: Colors.grey.shade300),
                    //     borderRadius: BorderRadius.circular(12),
                    //   ),
                    //   child: DropdownButtonHideUnderline(
                    //     child: DropdownButton<String>(
                    //       value: selectedCategory,
                    //       isExpanded: true,
                    //       icon: Icon(Icons.keyboard_arrow_down),
                    //       items: ["Shopping", "Food", "Transport", "Bills"]
                    //           .map((item) => DropdownMenuItem(
                    //                 value: item,
                    //                 child: Row(
                    //                   children: [
                    //                     Icon(Icons.shopping_bag,
                    //                         color: Colors.redAccent),
                    //                     SizedBox(width: 10),
                    //                     Text(
                    //                       item,
                    //                       style: TextStyle(
                    //                           fontSize:
                    //                               SizeConfig.blockWidth * 4),
                    //                     ),
                    //                   ],
                    //                 ),
                    //               ))
                    //           .toList(),
                    //       onChanged: (value) {
                    //         setState(() {
                    //           selectedCategory = value;
                    //         });
                    //       },
                    //     ),
                    //   ),
                    // ),
                    // SizedBox(height: SizeConfig.blockHeight * 3),
                    // TextField(
                    //   decoration: InputDecoration(
                    //     hintText: "Note (optional)",
                    //     border: UnderlineInputBorder(),
                    //   ),
                    // ),
                    // SizedBox(height: SizeConfig.blockHeight * 25),
                    // GestureDetector(
                    //   onTap: () {
                    //     Navigator.pushAndRemoveUntil(
                    //       context,
                    //       MaterialPageRoute(
                    //           builder: (context) => SuccessScreen()),
                    //       (route) => false,
                    //       // route.isFirst
                    //     );
                    //   },
                    //   child: Container(
                    //     width: double.infinity,
                    //     padding: EdgeInsets.symmetric(vertical: 16),
                    //     decoration: BoxDecoration(
                    //       gradient: LinearGradient(
                    //         colors: [
                    //           Colors.deepPurple,
                    //           Colors.pinkAccent,
                    //         ],
                    //       ),
                    //       borderRadius: BorderRadius.circular(20),
                    //     ),
                    //     child: Center(
                    //       child: Text(
                    //         isExpense ? "Add Expense" : "Add Income",
                    //         style: TextStyle(
                    //           color: Colors.white,
                    //           fontWeight: FontWeight.bold,
                    //           fontSize: SizeConfig.blockWidth * 4,
                    //         ),
                    //       ),
                    //     ),
                    //   ),
                    // ),
                    // SizedBox(height: SizeConfig.blockHeight * 4),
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
    firstNameController.dispose();
    lastNameController.dispose();
    passwordController.dispose();
    emailController.dispose();
    amountController.dispose();
    dateController.dispose();
    super.dispose();
  }
}
