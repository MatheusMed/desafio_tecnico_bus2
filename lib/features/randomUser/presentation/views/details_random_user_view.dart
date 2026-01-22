// ignore_for_file: use_build_context_synchronously

import 'package:cached_network_image/cached_network_image.dart';
import 'package:desafio_tecnico_bus2/features/core/extensions/formtar_data.dart';
import 'package:desafio_tecnico_bus2/features/core/extensions/snack_bar_extension.dart';
import 'package:desafio_tecnico_bus2/features/randomUser/presentation/viewmodels/get_all_storage_random_view_model.dart';
import 'package:flutter/material.dart';
import 'package:get_it/get_it.dart';

import '../../domain/entities/user_entity.dart';

class DetailsRandomUserView extends StatefulWidget {
  final bool isDetailsSave;
  final UserEntity user;

  const DetailsRandomUserView({
    super.key,
    required this.user,
    required this.isDetailsSave,
  });

  @override
  State<DetailsRandomUserView> createState() => _DetailsRandomUserViewState();
}

class _DetailsRandomUserViewState extends State<DetailsRandomUserView> {
  final _viewModel = GetIt.I.get<GetAllStorageRandomViewModel>();
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      floatingActionButton: widget.isDetailsSave
          ? FloatingActionButton(
              backgroundColor: Colors.red,
              onPressed: () async {
                await _viewModel.removerItem(id: widget.user.localId!);

                if (!mounted) return;

                context.snackBar(
                  message: "Usuário excluído e banco de dados atualizado.",
                );

                Navigator.pop(context);
              },
              child: Icon(Icons.delete_forever, color: Colors.white, size: 30),
            )
          : FloatingActionButton(
              onPressed: () async {
                await _viewModel.salvarRandomUser(
                  key: "users",
                  value: widget.user,
                );

                if (!mounted) return;

                context.snackBar(message: "Usuário salvo com sucesso.");

                Navigator.pop(context);
              },
              backgroundColor: Colors.green,
              child: Icon(Icons.save, color: Colors.white, size: 30),
            ),
      appBar: AppBar(
        title: Text('${widget.user.name.first} ${widget.user.name.last}'),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            CircleAvatar(
              radius: 60,
              backgroundImage: CachedNetworkImageProvider(
                widget.user.picture.large,
              ),
            ),
            const SizedBox(height: 20),
            Text(
              '${widget.user.name.title} ${widget.user.name.first} ${widget.user.name.last}',
              style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 25),

            _buildGroup('Informações básicas', [
              _infoTile('Email', widget.user.email),
              _infoTile('Gênero', widget.user.gender),
              _infoTile('Telefone', widget.user.phone),
              _infoTile('Celular', widget.user.cell),
              _infoTile('Nacionalidade', widget.user.nat),
            ], context),

            _buildGroup('Localização', [
              _infoTile(
                'Rua',
                '${widget.user.location.street.number} ${widget.user.location.street.name}',
              ),
              _infoTile('Cidade', widget.user.location.city),
              _infoTile('Estado', widget.user.location.state),
              _infoTile('País', widget.user.location.country),
              _infoTile('CEP', widget.user.location.postcode.toString()),
              _infoTile('Latitude', widget.user.location.coordinates.latitude),
              _infoTile(
                'Longitude',
                widget.user.location.coordinates.longitude,
              ),
            ], context),

            _buildGroup('Login', [
              _infoTile('Usuário', widget.user.login.username),
              _infoTile('UUID', widget.user.login.uuid),
              _infoTile('MD5', widget.user.login.md5),
              _infoTile('SHA1', widget.user.login.sha1),
              _infoTile('SHA256', widget.user.login.sha256),
            ], context),

            _buildGroup('Nascimento', [
              _infoTile('Data', widget.user.dob.date.formatIsoDate()),
              _infoTile('Idade', '${widget.user.dob.age}'),
            ], context),

            _buildGroup('Registrado', [
              _infoTile('Data', widget.user.registered.date.formatIsoDate()),
              _infoTile('Idade', '${widget.user.registered.age}'),
            ], context),

            _buildGroup('Documento', [
              _infoTile('Nome', widget.user.id.name),
              _infoTile('Valor', widget.user.id.value ?? 'Não informado'),
            ], context),

            const SizedBox(height: 16),
          ],
        ),
      ),
    );
  }

  Widget _buildGroup(
    String title,
    List<Widget> children,
    BuildContext context,
  ) {
    return Card(
      margin: const EdgeInsets.only(bottom: 12),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: Theme(
        data: Theme.of(context).copyWith(
          dividerColor: Colors.transparent, // remove linha interna
        ),
        child: ExpansionTile(
          initiallyExpanded: true,
          title: Text(
            title,
            style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
          ),
          childrenPadding: const EdgeInsets.symmetric(horizontal: 16),
          children: children,
        ),
      ),
    );
  }

  Widget _infoTile(String label, String value) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(vertical: 10),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            label,
            style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w500),
          ),
          const SizedBox(width: 10),
          Expanded(
            child: Text(
              value,
              textAlign: TextAlign.right,
              style: const TextStyle(fontSize: 16),
            ),
          ),
        ],
      ),
    );
  }
}
