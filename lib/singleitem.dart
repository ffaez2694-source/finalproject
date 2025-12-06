import 'package:flutter/material.dart';

class Singlepro extends StatefulWidget {
  final data;
  const Singlepro({super.key, this.data});

  @override
  State<Singlepro> createState() => _SingleproState();
}

class _SingleproState extends State<Singlepro> {
  
  int _rating = 0;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(),
      body: ListView(
        children: [
          Center(
            child: Container(
                width: 350,
                height: 400,
                decoration:
                    BoxDecoration(borderRadius: BorderRadius.circular(20)),
                child: ClipRRect(
                  borderRadius:
                      BorderRadius.circular(20),
                  child: Image.asset(
                    widget.data["image"],
                    fit: BoxFit
                        .fill, 
                  ),
                )),
          ),
          SizedBox(
            height: 30,
          ),
          Container(
              child: Text(
            widget.data["title"],
            textAlign: TextAlign.center,
            style: TextStyle(
                fontWeight: FontWeight.bold,
                color: Color.fromARGB(255, 89, 112, 6),
                fontSize: 30),
          )),
          Container(
              child: Text(
            widget.data["sub"],
            textAlign: TextAlign.center,
            style: TextStyle(
                fontWeight: FontWeight.bold,
                color: Color.fromARGB(255, 156, 170, 103),
                fontSize: 20),
          )),
          SizedBox(
            height: 20,
          ),
          Center(
            child: StarRow(
              count: 5,
              initialRating: _rating,
              allowClear: true, // لو ضغط على نفس النجمة يمسح التقييم
              onChanged: (value) {
                setState(() {
                  _rating = value;
                });
              },
            ),
          ),
          const SizedBox(height: 20),
          Center(
            child: Container(
              padding: EdgeInsets.all(5),
              width: 250,
              height: 40,
              decoration: BoxDecoration(
                color: Color.fromARGB(255, 89, 112, 6),
                borderRadius: BorderRadius.circular(12),
              ),
              child: Text(
                " Rating: $_rating",
                textAlign: TextAlign.center,
                style: TextStyle(
                    fontWeight: FontWeight.bold,
                    color: Color.fromARGB(255, 255, 255, 255),
                    fontSize: 18),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class StarRow extends StatefulWidget {
  final int count;
  final int initialRating;
  final ValueChanged<int>? onChanged;
  final bool allowClear;

  const StarRow({
    super.key,
    this.count = 3,
    this.initialRating = 0,
    this.onChanged,
    this.allowClear = false,
  });

  @override
  State<StarRow> createState() => _StarRowState();
}

class _StarRowState extends State<StarRow> {
  late int rating;

  @override
  void initState() {
    super.initState();
    rating = widget.initialRating.clamp(0, widget.count);
  }

  void _setRating(int value) {
    setState(() {
      if (widget.allowClear && rating == value) {
        rating = 0;
      } else {
        rating = value;
      }
    });
    if (widget.onChanged != null) widget.onChanged!(rating);
  }

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: List.generate(widget.count, (index) {
        final filled = index < rating;
        return IconButton(
          padding: EdgeInsets.zero,
          constraints: const BoxConstraints(),
          onPressed: () => _setRating(index + 1),
          icon: Icon(
            filled ? Icons.star : Icons.star_border,
            color: filled ? Colors.amber : Colors.grey,
            size: 32,
          ),
        );
      }),
    );
  }
}
