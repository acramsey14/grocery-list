import 'package:flutter/material.dart';
import 'package:to_dont_list/objects/item.dart';

typedef GroceryListChangedCallback = Function(GroceryItem item, bool completed);
typedef GroceryListRemovedCallback = Function(GroceryItem item);
typedef GroceryListEditedCallback = void Function(GroceryItem item);

class GroceryListItem extends StatefulWidget {
  GroceryListItem({
    required this.item,
    required this.completed,
    required this.onListChanged,
    required this.onDeleteItem,
    required this.onEditItem,
  }) : super(key: ObjectKey(item));

  final GroceryItem item;
  final bool completed;

  final GroceryListChangedCallback onListChanged;
  final GroceryListRemovedCallback onDeleteItem;
  final GroceryListEditedCallback onEditItem;

  Color _getColor(BuildContext context) {
    // The theme depends on the BuildContext because different
    // parts of the tree can have different themes.
    // The BuildContext indicates where the build is
    // taking place and therefore which theme to use.

    return completed //
        ? Theme.of(context).colorScheme.onSurfaceVariant
        : Theme.of(context).colorScheme.primary;
  }

  TextStyle? _getTextStyle(BuildContext context) {
    if (!completed) return null;
// Use the theme's text color for completed items
// while keeping the strikethrough style.
    return TextStyle(
      color: Theme.of(context).colorScheme.onSurface,
      decoration: TextDecoration.lineThrough,
    );
  }

  @override
  State<GroceryListItem> createState() => _GroceryListItemState();
}

class _GroceryListItemState extends State<GroceryListItem> {
  Future<void> _editItem() async {
    final nameController = TextEditingController(
      text: widget.item.name,
    );

    final quantityController = TextEditingController(
      text: widget.item.quantity.toString(),
    );

    try {
      await showDialog<void>(
        context: context,
        builder: (dialogContext) {
          return AlertDialog(
            title: const Text('Edit Grocery Item'),
            content: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                TextField(
                  controller: nameController,
                  decoration: const InputDecoration(
                    labelText: 'Item name',
                  ),
                ),
                TextField(
                  controller: quantityController,
                  keyboardType: TextInputType.number,
                  decoration: const InputDecoration(
                    labelText: 'Quantity',
                  ),
                ),
              ],
            ),
            actions: [
              TextButton(
                onPressed: () {
                  Navigator.pop(dialogContext);
                },
                child: const Text('Cancel'),
              ),
              ElevatedButton(
                onPressed: () {
                  final newName = nameController.text.trim();
                  final newQuantity =
                      int.tryParse(quantityController.text.trim());

                  if (newName.isEmpty ||
                      newQuantity == null ||
                      newQuantity < 1) {
                    return;
                  }

                  widget.item.name = newName;
                  widget.item.quantity = newQuantity;
                  widget.onEditItem(widget.item);

                  Navigator.pop(dialogContext);
                },
                child: const Text('Save'),
              ),
            ],
          );
        },
      );
    } finally {
      nameController.dispose();
      quantityController.dispose();
    }
  }

  @override
  Widget build(BuildContext context) {
    return ListTile(
      onTap: () {
        widget.onListChanged(widget.item, widget.completed);
      },
      /*onLongPress: widget.completed
          ? () {
              widget.onDeleteItem(widget.item);
            }
          : null,*/
      leading: CircleAvatar(
        backgroundColor: widget._getColor(context),
        child: Text(widget.item.quantity.toString()),
      ),
      title: Text(
        widget.item.name,
        style: widget._getTextStyle(context),
      ),
      // Display the estimated price based on quantity.
      subtitle: Text(
        'Estimated cost: \$${widget.item.estimatedCost.toStringAsFixed(2)}',
      ),

      //OverflowBar implementation from https://api.flutter.dev/flutter/widgets/OverflowBar-class.html
      trailing: OverflowBar(
        spacing: 8,
        overflowAlignment: OverflowBarAlignment.end,
        children: <Widget>[
          ElevatedButton(
            key: const Key("Increment"),
            onPressed: () {
              setState(() {
                widget.item.increment();
              });
              widget.onEditItem(widget.item);
            },
            child: const Text('+'),
          ),
          ElevatedButton(
              key: const Key("Decrement"),
              onPressed: () {
                setState(() {
                  widget.item.decrement();
                });

                if (widget.item.quantity == 0) {
                  widget.onDeleteItem(widget.item);
                } else {
                  widget.onEditItem(widget.item);
                }
              },
              child: const Text('-')),
          //edit item button
          ElevatedButton(
            key: const Key("Edit"),
            onPressed: _editItem,
            child: const Text('Edit'),
          ),
          //delete item buttom
          ElevatedButton(
            key: const Key("Remove"),
            onPressed: () {
              setState(() {
                widget.onDeleteItem(widget.item);
              });
            },
            child: const Text('Remove'),
          ),
        ],
      ),
    );
  }
}
