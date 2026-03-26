import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

class SliderRating extends StatefulWidget {
  const SliderRating({super.key});

  @override
  State<SliderRating> createState() => SliderState();
}

class SliderState extends State<SliderRating> {
  double value = 50;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text("Rating (Slider)", style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
        Slider(
            value: value,
            min: 0,
            max: 100,
            divisions: 100,
            label: value.round().toString(),
            onChanged: (newValue) {
              setState(() {
                value = newValue;
              });
            },
          ),

        Text("Current Value: ${value.round()}", style: const TextStyle(fontSize: 20)),
      ],
    );
  }
}

class ActiveSwitch extends StatefulWidget
{
  ActiveSwitch({super.key});

  @override
  State<ActiveSwitch> createState() => ActiveSwitchState();
}

class ActiveSwitchState extends State<ActiveSwitch>
{
  bool isActive = false;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text("Active(Switch)", style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
        Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text("Is movie active? "),
          Switch(value: isActive,
            onChanged: (value) {
              setState(() {
                isActive = value;
              });
            })
        ],
    )
    ]);
  }
}
class GenreRaidoListTitle extends StatefulWidget
{
  GenreRaidoListTitle({super.key});

  @override
  State<GenreRaidoListTitle> createState() => GenreRaidoListTitleState();
}
class GenreRaidoListTitleState extends State<GenreRaidoListTitle>
{
  String? selectedValue;


  @override
  Widget build(BuildContext context) {
    // TODO: implement build
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children:[
        Text("Genre(RadioListTitle)", style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
        RadioListTile<String>(
          title: const Text("Action"),
          value: "Action",
          groupValue: selectedValue,
          onChanged: (value) {
            setState(() {
              selectedValue = value;
            });
          }
        ),
        RadioListTile<String>(
            title: const Text("Comedy"),
            value: "Comedy",
            groupValue: selectedValue,
            onChanged: (value) {
              setState(() {
                selectedValue = value;
              });
            }
        ),
        Text("Selected genre: ${selectedValue ?? 'None'}"),
      ]
    );
  }
}
class DatePicker extends StatefulWidget {
  const DatePicker({super.key});

  @override
  State<DatePicker> createState() => _DatePickerDemoState();
}

class _DatePickerDemoState extends State<DatePicker> {
  DateTime? selectedDate;

  Future<void> _openDatePicker(BuildContext context) async {
    final DateTime? picked = await showDatePicker(
      context: context,
      initialDate: selectedDate ?? DateTime.now(),
      firstDate: DateTime(2000),
      lastDate: DateTime(2100),
    );

    if (picked != null) {
      setState(() {
        selectedDate = picked;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        const Text(
          "Release Date (DatePicker)",
          style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
        ),
        const SizedBox(height: 8),
        ElevatedButton(
          onPressed: () => _openDatePicker(context),
          child: const Text("Open Date Picker"),
        ),
        const SizedBox(height: 8),
        Text(
          selectedDate == null
              ? "No date selected"
              : "Selected date: ${selectedDate!.day}/${selectedDate!.month}/${selectedDate!.year}",
        ),
      ],
    );
  }
}


class Exe2 extends StatelessWidget {
  const Exe2({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
          title: Text("Exercise 2 - Input Controls demo")
      ),
      body: Column(
        children: [
          SliderRating(),
          Container(
            margin: const EdgeInsets.only(top: 20),
            child: ActiveSwitch(),
          ),
          Container(
            margin: const EdgeInsets.only(top: 20),
            child: GenreRaidoListTitle(),
          ),
          Container(
            margin: const EdgeInsets.only(top: 20),
            child: DatePicker(),
          ),
        ],
      ),
    );
  }
}