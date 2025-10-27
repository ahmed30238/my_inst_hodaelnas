enum ChatTypes {
  private(type: "private"),
  group(type: "group");

  final String type;

  const ChatTypes({required this.type});
}

// extension ChatTypesEnum on ChatTypes {
//   String get type {
//     return switch (this) {
//       ChatTypes.group => "group",
//       ChatTypes.private => "private",
//     };
//   }
// }
