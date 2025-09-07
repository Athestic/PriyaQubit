import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

class Uihelper {
  // Custom TextField
  static CustomTexField(TextEditingController controller, String text,
      IconData iconData, bool tohide) {
    return Padding(
      padding: const EdgeInsets.all(10.0),
      child: TextField(
        controller: controller,
        obscureText: tohide,
        decoration: InputDecoration(
          hintText: text,
          prefixIcon: Icon(iconData),
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(10),
          ),
        ),
      ),
    );
  }

  // Custom Button
  static CustomButton(VoidCallback voidcallback, String text) {
    return SizedBox(
      height: 50,
      width: 200,
      child: ElevatedButton(
        onPressed: () {
          voidcallback();
        },
        style: ElevatedButton.styleFrom(
          backgroundColor: Colors.purple,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(10),
          ),
        ),
        child: Text(
          text,
          style: const TextStyle(color: Colors.white, fontSize: 20),
        ),
      ),
    );
  }

  // Custom Dropdown
  static Widget CustomDropDown<T>({

    required T? selectedValue,
    required List<T> items,
    required String hintText,
    required ValueChanged<T?> onChanged,
  }) {
    return Padding(
      padding: const EdgeInsets.all(10.0),
      child: DropdownButtonFormField<T>(
        value: selectedValue,
        decoration: InputDecoration(
          border: OutlineInputBorder(borderRadius: BorderRadius.circular(10)),
          contentPadding: const EdgeInsets.symmetric(horizontal: 10),
        ),
        hint: Text(hintText),
        items: items
            .map(
              (value) => DropdownMenuItem<T>(
            value: value,
            child: Text(value.toString()),
          ),
        )
            .toList(),
        onChanged: onChanged,
      ),
    );
  }

  // Custom Checkbox
  static Widget CustomCheckBox({
    required bool value,
    required ValueChanged<bool?> onChanged,
    required String title,
  }) {
    return Padding(
      padding: const EdgeInsets.all(10.0),
      child: CheckboxListTile(
        value: value,
        onChanged: onChanged,
        title: Text(title),
        controlAffinity: ListTileControlAffinity.leading,
        contentPadding: EdgeInsets.zero,
      ),
    );
  }
  static CustomAlert(BuildContext context,String text)
  {
    return showDialog(context: context, builder: (BuildContext context)
    {
      return AlertDialog(
        title: Text(text,),
      );
    });
  }
}

