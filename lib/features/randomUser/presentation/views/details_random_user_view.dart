import 'package:cached_network_image/cached_network_image.dart';
import 'package:desafio_tecnico_bus2/features/core/extensions/formtar_data.dart';
import 'package:flutter/material.dart';

import '../../domain/entities/user_entity.dart';

class DetailsRandomUserView extends StatelessWidget {
  final UserEntity user;

  const DetailsRandomUserView({super.key, required this.user});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('${user.name.first} ${user.name.last}')),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            CircleAvatar(
              radius: 60,
              backgroundImage: CachedNetworkImageProvider(user.picture.large),
            ),
            const SizedBox(height: 20),
            Text(
              '${user.name.title} ${user.name.first} ${user.name.last}',
              style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 25),
            _infoTile('Email', user.email),
            _infoTile('Gênero', user.gender),
            _infoTile('Telefone', user.phone),
            _infoTile('Celular', user.cell),
            _infoTile('Nacionalidade', user.nat),
            const SizedBox(height: 15),
            _sectionTitle('Localização'),
            _infoTile(
              'Rua',
              '${user.location.street.number} ${user.location.street.name}',
            ),
            _infoTile('Cidade', user.location.city),
            _infoTile('Estado', user.location.state),
            _infoTile('País', user.location.country),
            _infoTile('CEP', '${user.location.postcode}'),
            _infoTile('Latitude', user.location.coordinates.latitude),
            _infoTile('Longitude', user.location.coordinates.longitude),
            const SizedBox(height: 15),
            _sectionTitle('Login'),
            _infoTile('Usuário', user.login.username),
            _infoTile('UUID', user.login.uuid),
            _infoTile('MD5', user.login.md5),
            _infoTile('SHA1', user.login.sha1),
            _infoTile('SHA256', user.login.sha256),
            const SizedBox(height: 15),
            _sectionTitle('Nascimento'),
            _infoTile('Data', user.dob.date.formatIsoDate()),
            _infoTile('Idade', '${user.dob.age}'),
            const SizedBox(height: 15),
            _sectionTitle('Registrado'),
            _infoTile('Data', user.registered.date.formatIsoDate()),
            _infoTile('Idade', '${user.registered.age}'),
            const SizedBox(height: 15),
            _sectionTitle('Documento'),
            _infoTile('Nome', user.id.name),
            _infoTile('Valor', user.id.value ?? 'Não informado'),
            const SizedBox(height: 30),
          ],
        ),
      ),
    );
  }

  Widget _sectionTitle(String text) {
    return Align(
      alignment: Alignment.centerLeft,
      child: Text(
        text.toString(),
        style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
      ),
    );
  }

  Widget _infoTile(String label, String value) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(vertical: 10),
      decoration: const BoxDecoration(
        border: Border(bottom: BorderSide(color: Colors.black12)),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            label.toString(),
            style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w500),
          ),
          const SizedBox(width: 10),
          Expanded(
            child: Text(
              value.toString(),
              textAlign: TextAlign.right,
              style: const TextStyle(fontSize: 16),
            ),
          ),
        ],
      ),
    );
  }
}
