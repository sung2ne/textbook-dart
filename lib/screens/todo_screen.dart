import 'package:flutter/material.dart';

class TodoScreen extends StatelessWidget {
  const TodoScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('할 일 목록'),
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
        actions: [
          IconButton(
            icon: const Icon(Icons.logout),
            onPressed: () {
              // 로그아웃 처리 (Ch 05에서 구현)
            },
          ),
        ],
      ),
      body: const _TodoBody(),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          // 할 일 추가 (Ch 05에서 구현)
        },
        child: const Icon(Icons.add),
      ),
    );
  }
}

class _TodoBody extends StatelessWidget {
  const _TodoBody();

  @override
  Widget build(BuildContext context) {
    return const Center(
      child: Text('할 일이 없습니다.'),
    );
  }
}
