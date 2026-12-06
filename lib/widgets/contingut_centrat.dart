import 'package:flutter/material.dart';

// Responsivitat: en un mòbil el contingut ocupa tota l'amplada; en una
// tauleta, un ordinador o el mòbil en horitzontal no s'estira més de
// [ampladaMaxima] i queda centrat, perquè els formularis i les targetes
// no quedin massa amples.
class ContingutCentrat extends StatelessWidget {
  const ContingutCentrat({
    super.key,
    required this.child,
    this.ampladaMaxima = 600,
  });

  final Widget child;
  final double ampladaMaxima;

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        if (constraints.maxWidth <= ampladaMaxima) return child;
        return Align(
          alignment: Alignment.topCenter,
          child: ConstrainedBox(
            constraints: BoxConstraints(maxWidth: ampladaMaxima),
            child: child,
          ),
        );
      },
    );
  }
}
