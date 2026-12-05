import 'package:material_ui/material_ui.dart';
import 'package:expense_tracker/components/colors.dart';
import 'package:hive_ce_flutter/hive_flutter.dart';


class HomePage extends StatefulWidget {
  HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  final myBox = Hive.box('myBox');

  final TextEditingController _expenseController = TextEditingController();

  final TextEditingController _amountController = TextEditingController();
  
                                
@override 
  void dispose() {
    _expenseController.dispose();
    _amountController.dispose();
    super.dispose();
  }
 
  Widget build(BuildContext context) {
    return Scaffold(
        backgroundColor: Colors.grey[200],
        appBar: AppBar(
            centerTitle: true,
            title: Text('Expense Tacker', style: TextStyle(color: primaryColor, fontSize: 24),)
        ),
        body: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
                Expanded(
                  child: Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 8),
                    child: ListView.builder(itemCount: myBox.length, itemBuilder: (context, index) {
                      final item = myBox.getAt(index) as Map;
                              
                      return Padding(
                        padding: const EdgeInsets.all(25.0),
                        child: Card(
                          
                          color: primaryColor,
                          child: ListTile(
                            
                            title: Text(item['title'].toString(), style: TextStyle(color: Colors.white, fontSize: 18,),),
                            subtitle: Text('₹ ${item['amount']}', style: TextStyle(color: Colors.white, fontSize: 15,)),
                            trailing: IconButton(
                              icon: Icon(Icons.delete, color: Colors.white),
                              onPressed: () {
                                setState(() {
                                   myBox.deleteAt(index);
                                 });
                               }, 
                              ), 
                          ),
                        ),
                      );
                    },),
                  ),
                ),
                
            ],
        ),
        floatingActionButton: FloatingActionButton(
            backgroundColor: primaryColor,
            foregroundColor: Colors.white,
             onPressed: (){
                showDialog(context: context, builder: (context) {
                  return AlertDialog(
                    backgroundColor: Colors.white,
                    title: Text('Add expense', style: TextStyle(color: primaryColor),),
                    
                    content: Column(
                      mainAxisSize: MainAxisSize.min,
                        children: [
                           const SizedBox(height: 25,),
                            //input for expense name
                            TextField(
                                controller: _expenseController,
                                keyboardType: TextInputType.text,
                                decoration: InputDecoration(
                                    labelText: 'Expense:',
                                    hintText: 'Add Expense',
                                    enabledBorder: OutlineInputBorder(
                                        borderRadius: BorderRadius.circular(15),
                                        borderSide: BorderSide(color: Colors.grey.shade400)
                                    ),
                                    focusedBorder: OutlineInputBorder(
                                        borderRadius: BorderRadius.circular(15),
                                        borderSide: BorderSide(color: primaryColor)
                                    )
                                ),
                            ),
                            const SizedBox(height: 25,),
                            //input for amount
                            TextField(
                                controller: _amountController,
                                 keyboardType: TextInputType.number,
                                 decoration: InputDecoration(
                                    labelText: 'Amount:',
                                    hintText: 'Add Amount',
                                    suffix: Icon(Icons.currency_rupee),
                                    enabledBorder: OutlineInputBorder(
                                        borderRadius: BorderRadius.circular(15),
                                        borderSide: BorderSide(color: Colors.grey.shade400)
                                    ),
                                    focusedBorder: OutlineInputBorder(
                                        borderRadius: BorderRadius.circular(15),
                                        borderSide: BorderSide(color: primaryColor)
                                    )
                                ),
                            ),
                            const SizedBox(height: 25,)
                        ],
                    ),
                    
                    actions: [
                        Padding(
                          padding: const EdgeInsets.all(25.0),
                          
                          child: TextButton(
                              style: TextButton.styleFrom(
                                  backgroundColor: primaryColor,
                                  shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(15)
                                  )
                              ),
                              onPressed: (){
                                setState(() {
                                  String expenseName = _expenseController.text;
                                  double? amount = double.tryParse(_amountController.text);
      
                                  if(amount != null && expenseName.isNotEmpty){
                                    myBox.add({
                                      'title': expenseName,
                                      'amount': amount,
                                      'date': DateTime.now().toString().split(' ')[0],
                                     }
                                    );
                                      }
                                   });
                                  Navigator.pop(context);
                                  _expenseController.clear();
                                  _amountController.clear();
                                  
                              }, 
                              child: Text('Add', style: TextStyle(color: Colors.white, fontSize: 18),)),
                        )
                    ],
                  );
                },);
             },
             child: Icon(Icons.add),
             )
    );
  }
}