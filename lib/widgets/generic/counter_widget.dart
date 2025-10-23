import 'package:flutter/material.dart';

class CounterWidget extends StatefulWidget {
  final int initialCount;
  final int minimumCount;
  final int? maximumCount;
  final Function(int count)? onChanged;

  const CounterWidget(
      this.initialCount, this.minimumCount, this.maximumCount, this.onChanged,
      {Key? key})
      : super(key: key);

  @override
  _CounterWidget createState() => _CounterWidget(initialCount);
}

class _CounterWidget extends State<CounterWidget> {
  int _count;

  _CounterWidget(this._count);

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      mainAxisAlignment: MainAxisAlignment.start,
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        FloatingActionButton.small(
            heroTag: null,
            child: const Icon(Icons.remove),
            onPressed: widget.onChanged != null
                ? () {
                    setState(() {
                      if (_count > widget.minimumCount) {
                        _count--;

                        widget.onChanged!(_count);
                      }
                    });
                  }
                : null),
        const SizedBox(width: 16),
        Text(
          _count.toString(),
          style: const TextStyle(fontSize: 18),
        ),
        const SizedBox(width: 16),
        FloatingActionButton.small(
            heroTag: null,
            child: const Icon(Icons.add),
            onPressed: widget.onChanged != null
                ? () {
                    setState(() {
                      if (widget.maximumCount == null ||
                          _count < widget.maximumCount!) {
                        _count++;

                        widget.onChanged!(_count);
                      }
                    });
                  }
                : null),
      ],
    );
  }
}
