import 'package:flutter/material.dart';

class TalaButton extends StatefulWidget {
  final void Function()? onTap;
  final double? height;
  final double? width;
  final double? tall;
  final double? borderRadius;
  final double? elevation;
  final Widget? child;

  const TalaButton({
    super.key,
    this.onTap,
    this.height,
    this.width,
    this.tall,
    this.elevation,
    this.borderRadius,
    this.child,
  });

  @override
  State<TalaButton> createState() => _TalaButtonState();
}

class _TalaButtonState extends State<TalaButton> {
  late double _topOffset;

  @override
  void initState() {
    super.initState();
    _topOffset = 0.0;
  }

  @override
  Widget build(BuildContext context) {
    return Material(
      elevation: (widget.elevation ?? 5) - _topOffset,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(widget.borderRadius ?? 5),
      ),
      color: Colors.transparent,
      child: GestureDetector(
        onTapDown: (details) {
          setState(() {
            _topOffset = widget.tall ?? 5.0;
          });
        },
        onTapUp: (details) {
          setState(() {
            _topOffset = 0.0;
          });
          Future.delayed(const Duration(milliseconds: 10), () {
            if (mounted) {
              widget.onTap?.call();
            }
          });
        },
        onTapCancel: () {
          setState(() {
            _topOffset = 0.0;
          });
        },
        child: SizedBox(
          height: widget.height ?? 60,
          width: widget.width,
          child: Stack(
            children: [
              Positioned(
                top: (widget.tall ?? 5.0) * 2,
                left: 0,
                right: 0,
                child: Container(
                  height: (widget.height ?? 60) - ((widget.tall ?? 5.0) * 2),
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(
                      widget.borderRadius ?? 5,
                    ),
                    color: const Color(0xFFFF9A00),
                  ),
                ),
              ),
              AnimatedPositioned(
                duration: const Duration(milliseconds: 400),
                curve: Curves.elasticOut,
                top: _topOffset,
                left: 0,
                right: 0,
                child: Container(
                  height: (widget.height ?? 60) - (widget.tall ?? 5.0),
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(
                      widget.borderRadius ?? 5,
                    ),
                    color: const Color(0xFFFFD93D),
                  ),
                  child: Center(child: widget.child),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
