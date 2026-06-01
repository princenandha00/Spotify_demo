import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:spotify_app/common/helpers/Is_dark_mode.dart';

class BasicAppbar extends StatelessWidget implements PreferredSizeWidget {
  final Widget ? title;
  final Widget ?  action ;
  final Color ? backgroundColor;
  final changeIcon ;
  const BasicAppbar ({super. key, this.title, this.changeIcon = false, this.action, this.backgroundColor});
  @override
  Widget build(BuildContext context) {
    return AppBar(
      backgroundColor: backgroundColor ?? Colors.transparent,
      elevation: 0,
      toolbarHeight: 37,
      centerTitle: true,
      title: title ?? const Text(""),
      actions: [
        if (action != null) action!,
      ],
      leading:changeIcon ? IconButton(onPressed: (){}, icon: Icon(CupertinoIcons.search,size: 25,)) :  IconButton(
        onPressed: () {Navigator.pop(context);},
        icon: Container(
          height: 50,
          width: 50,
          decoration: BoxDecoration(
            color: context.isDarkMode
                ? Colors.white.withOpacity(0.03)
                : Colors.black.withOpacity(0.03),
            shape: BoxShape.circle,
          ),
          child: Icon(CupertinoIcons.back,size: 20,),
        ),
      ),
    );
  }
  @override
  Size get preferredSize => const Size.fromHeight(kToolbarHeight);
}
