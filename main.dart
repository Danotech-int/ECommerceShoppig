import 'dart:io';

/*
1.⁠ ⁠View Products

2.⁠ ⁠Add Product to Cart

3.⁠ ⁠View Cart

4.⁠ ⁠Logout

*/
void stocks(){
  print("1. Running Shoes");
  print("2. Bling Watch");
  print("3. Leather Jacket");
}

void shoppingOpt(){
  print("");
  print("1. View Products");
  print("2. Add Product to cart 🛒");
  print("3. View Cart👀");
  print("4. Logout");
  print("5. Remove Product from cart 🛒");
  print(" Enter option (1-4): ");
}

void shopping(){
  print(" ===== Welcome To Our Dart Store 🛒 =====");
  print("");
  print("");
  print("1. View Products");
  print("2. Add Product to cart 🛒");
  print("3. View Cart👀");
  print("4. Logout");
  print(" Enter option (1-4): ");
}

void menu(){
  print("n === Menu ===");
  print("");
  print("1. Sign Up");
  print("2. Login");
  print("3. Logout");
  print("4. Exit");
  print("Enter option (1-4): ");
}
void main(){
  List<String?> users = []; //stored user
  List<String?> viewCart = []; //users saved items

  while (true){
    print(" === Menu ===");
    print("1. Sign Up");
    print("2. Login");
    print("3. Logout");
    print("4. Exit");
    stdout.write("Enter option (1-4): ");

    String? choice = stdin.readLineSync();

    if (choice == "1" || choice?.toLowerCase() == "signup"){
      print("=== Sign Up ===");
      print("Enter Username");
      String? username = stdin.readLineSync();
      print("Enter Password: ");
      String? password = stdin.readLineSync();
      users.add("$username: $password");
      print("Sign Up Successful✅");


    } else if(choice == "2" || choice?.toLowerCase() =="login"){
      print("=== Login ===");
      print("Enter Username");
      String? username = stdin.readLineSync();
      print("Enter Password: ");
      String? password = stdin.readLineSync();

      String credentials = "$username: $password";
      if (users.contains(credentials)){
        print("Login successful! Welcome $username!✅");
        print('');
        print('');
        print('');
        bool isLoggedIn = true;
        while(isLoggedIn){
          shoppingOpt();
          String? shopChoice = stdin.readLineSync();
          if(shopChoice == "1"){
          stocks();
          print("\nPress Enter to return to the menu...");
          stdin.readLineSync();
          }else if(shopChoice == "2"){
          print("What product would you like to add?");
          stocks();

              String? addCartChoice = stdin.readLineSync();
              if(addCartChoice == "1"){
                print("Added Running Shoes successfully! ✅");
                viewCart.add("Running Shoes");
              }else if(addCartChoice == "2"){
                print("Added Bling Watch successfully! ✅");
                viewCart.add("Bling Watch");
            }else if(addCartChoice == "3"){
                print("Added Leather Jacket successfully! ✅");
                viewCart.add("Leather Jacket");
            }else{
                print("Invalid Option. Returning to main menu");

          }
          }else if(shopChoice == "3"){
            print("Here are your items: $viewCart ");

        }else if(shopChoice == "4"){
          menu();
        }else if(shopChoice == "5"){
         print("What item would you like to remove? $viewCart");
        }
        }

      }else{
        print("Invalid Username or password ");
      }

      }else if(choice == "3" || choice?.toLowerCase() == "Logout"){
      print("=== Logout ===");
      }

    }



}



