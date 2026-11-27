-- SFI - estructura actual de la base de datos MySQL
-- Generado el 27-11-2026 desde la base local.
-- Contiene solo DDL: no incluye registros, contrase?as ni credenciales.
-- La forma oficial de reconstruir el esquema sigue siendo: python manage.py migrate

SET NAMES utf8mb4;
SET FOREIGN_KEY_CHECKS = 0;

DROP TABLE IF EXISTS `auth_group`;
CREATE TABLE `auth_group` (
  `id` int NOT NULL AUTO_INCREMENT,
  `name` varchar(150) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `name` (`name`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

DROP TABLE IF EXISTS `auth_group_permissions`;
CREATE TABLE `auth_group_permissions` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `group_id` int NOT NULL,
  `permission_id` int NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `auth_group_permissions_group_id_permission_id_0cd325b0_uniq` (`group_id`,`permission_id`),
  KEY `auth_group_permissio_permission_id_84c5c92e_fk_auth_perm` (`permission_id`),
  CONSTRAINT `auth_group_permissio_permission_id_84c5c92e_fk_auth_perm` FOREIGN KEY (`permission_id`) REFERENCES `auth_permission` (`id`),
  CONSTRAINT `auth_group_permissions_group_id_b120cbf9_fk_auth_group_id` FOREIGN KEY (`group_id`) REFERENCES `auth_group` (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

DROP TABLE IF EXISTS `auth_permission`;
CREATE TABLE `auth_permission` (
  `id` int NOT NULL AUTO_INCREMENT,
  `name` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `content_type_id` int NOT NULL,
  `codename` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `auth_permission_content_type_id_codename_01ab375a_uniq` (`content_type_id`,`codename`),
  CONSTRAINT `auth_permission_content_type_id_2f476e4b_fk_django_co` FOREIGN KEY (`content_type_id`) REFERENCES `django_content_type` (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=129 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

DROP TABLE IF EXISTS `authtoken_token`;
CREATE TABLE `authtoken_token` (
  `key` varchar(40) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `created` datetime(6) NOT NULL,
  `user_id` bigint NOT NULL,
  PRIMARY KEY (`key`),
  UNIQUE KEY `user_id` (`user_id`),
  CONSTRAINT `authtoken_token_user_id_35299eff_fk_usuarios_usuario_id` FOREIGN KEY (`user_id`) REFERENCES `usuarios_usuario` (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

DROP TABLE IF EXISTS `carro_compras_configuraciondespacho`;
CREATE TABLE `carro_compras_configuraciondespacho` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `cargo_segundo_despacho` int unsigned NOT NULL,
  `capacidad_diaria` int unsigned NOT NULL,
  `dias_anticipacion_minima` int unsigned NOT NULL,
  `dias_horizonte` int unsigned NOT NULL,
  `despachos_activos` tinyint(1) NOT NULL,
  `actualizado_en` datetime(6) NOT NULL,
  PRIMARY KEY (`id`),
  CONSTRAINT `carro_compras_configuraciondespacho_chk_1` CHECK ((`cargo_segundo_despacho` >= 0)),
  CONSTRAINT `carro_compras_configuraciondespacho_chk_2` CHECK ((`capacidad_diaria` >= 0)),
  CONSTRAINT `carro_compras_configuraciondespacho_chk_3` CHECK ((`dias_anticipacion_minima` >= 0)),
  CONSTRAINT `carro_compras_configuraciondespacho_chk_4` CHECK ((`dias_horizonte` >= 0))
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

DROP TABLE IF EXISTS `carro_compras_despachoventa`;
CREATE TABLE `carro_compras_despachoventa` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `numero` smallint unsigned NOT NULL,
  `fecha_programada` date NOT NULL,
  `direccion` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `estado` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `cargo` int unsigned NOT NULL,
  `reserva_expira_en` datetime(6) DEFAULT NULL,
  `creado_en` datetime(6) NOT NULL,
  `actualizado_en` datetime(6) NOT NULL,
  `venta_id` bigint NOT NULL,
  `comentario_incidencia` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `entregado_en` datetime(6) DEFAULT NULL,
  `evidencia_entrega` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `motivo_incidencia` varchar(80) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `repartidor_id` bigint DEFAULT NULL,
  `salida_en` datetime(6) DEFAULT NULL,
  `tomado_en` datetime(6) DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `despacho_numero_unico_por_venta` (`venta_id`,`numero`),
  KEY `carro_compras_despac_repartidor_id_92ba8130_fk_usuarios_` (`repartidor_id`),
  CONSTRAINT `carro_compras_despac_repartidor_id_92ba8130_fk_usuarios_` FOREIGN KEY (`repartidor_id`) REFERENCES `usuarios_usuario` (`id`),
  CONSTRAINT `carro_compras_despac_venta_id_4f63193e_fk_carro_com` FOREIGN KEY (`venta_id`) REFERENCES `carro_compras_venta` (`id`),
  CONSTRAINT `carro_compras_despachoventa_chk_1` CHECK ((`numero` >= 0)),
  CONSTRAINT `carro_compras_despachoventa_chk_2` CHECK ((`cargo` >= 0)),
  CONSTRAINT `despacho_numero_valido` CHECK ((`numero` in (1,2)))
) ENGINE=InnoDB AUTO_INCREMENT=8 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

DROP TABLE IF EXISTS `carro_compras_detalle`;
CREATE TABLE `carro_compras_detalle` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `cantidad_producto` int unsigned NOT NULL,
  `subtotal_venta` int NOT NULL,
  `producto_id` bigint DEFAULT NULL,
  `id_venta_id` bigint NOT NULL,
  `imagen_producto` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `nombre_producto` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `precio_unitario` int NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `detalle_producto_unico_por_venta` (`id_venta_id`,`producto_id`),
  KEY `carro_compras_detall_producto_id_0d4bb7a7_fk_productos` (`producto_id`),
  CONSTRAINT `carro_compras_detall_id_venta_id_22d0feed_fk_carro_com` FOREIGN KEY (`id_venta_id`) REFERENCES `carro_compras_venta` (`id`),
  CONSTRAINT `carro_compras_detall_producto_id_0d4bb7a7_fk_productos` FOREIGN KEY (`producto_id`) REFERENCES `productos_producto` (`id`),
  CONSTRAINT `carro_compras_detalle_chk_1` CHECK ((`cantidad_producto` >= 0)),
  CONSTRAINT `detalle_cantidad_positiva` CHECK ((`cantidad_producto` > 0)),
  CONSTRAINT `detalle_precio_positivo` CHECK ((`precio_unitario` > 0)),
  CONSTRAINT `detalle_subtotal_no_negativo` CHECK ((`subtotal_venta` >= 0))
) ENGINE=InnoDB AUTO_INCREMENT=53 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

DROP TABLE IF EXISTS `carro_compras_detalledespacho`;
CREATE TABLE `carro_compras_detalledespacho` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `cantidad` int unsigned NOT NULL,
  `despacho_id` bigint NOT NULL,
  `detalle_id` bigint NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `detalle_unico_por_despacho` (`despacho_id`,`detalle_id`),
  KEY `carro_compras_detall_detalle_id_496ddebc_fk_carro_com` (`detalle_id`),
  CONSTRAINT `carro_compras_detall_despacho_id_084f6ef3_fk_carro_com` FOREIGN KEY (`despacho_id`) REFERENCES `carro_compras_despachoventa` (`id`),
  CONSTRAINT `carro_compras_detall_detalle_id_496ddebc_fk_carro_com` FOREIGN KEY (`detalle_id`) REFERENCES `carro_compras_detalle` (`id`),
  CONSTRAINT `cantidad_despacho_positiva` CHECK ((`cantidad` > 0)),
  CONSTRAINT `carro_compras_detalledespacho_chk_1` CHECK ((`cantidad` >= 0))
) ENGINE=InnoDB AUTO_INCREMENT=12 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

DROP TABLE IF EXISTS `carro_compras_eventodespacho`;
CREATE TABLE `carro_compras_eventodespacho` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `evento` varchar(40) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `estado_anterior` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `estado_nuevo` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `detalle` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `creado_en` datetime(6) NOT NULL,
  `despacho_id` bigint NOT NULL,
  `responsable_id` bigint DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `carro_compras_evento_despacho_id_0d14fd17_fk_carro_com` (`despacho_id`),
  KEY `carro_compras_evento_responsable_id_e7ab69ac_fk_usuarios_` (`responsable_id`),
  CONSTRAINT `carro_compras_evento_despacho_id_0d14fd17_fk_carro_com` FOREIGN KEY (`despacho_id`) REFERENCES `carro_compras_despachoventa` (`id`),
  CONSTRAINT `carro_compras_evento_responsable_id_e7ab69ac_fk_usuarios_` FOREIGN KEY (`responsable_id`) REFERENCES `usuarios_usuario` (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=7 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

DROP TABLE IF EXISTS `carro_compras_fechadespacho`;
CREATE TABLE `carro_compras_fechadespacho` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `fecha` date NOT NULL,
  `capacidad_override` int unsigned DEFAULT NULL,
  `cerrada` tinyint(1) NOT NULL,
  `motivo` varchar(180) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `actualizado_en` datetime(6) NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `fecha` (`fecha`),
  CONSTRAINT `carro_compras_fechadespacho_chk_1` CHECK ((`capacidad_override` >= 0))
) ENGINE=InnoDB AUTO_INCREMENT=69 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

DROP TABLE IF EXISTS `carro_compras_venta`;
CREATE TABLE `carro_compras_venta` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `fecha_compra` datetime(6) DEFAULT NULL,
  `total_venta` int NOT NULL,
  `estado_venta` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `webpay_transaction_id` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `webpay_payment_status` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `id_usuario_id` bigint NOT NULL,
  `direccion_despacho` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci,
  `estado_entrega` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `tipo_entrega` varchar(10) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `eliminado` tinyint(1) NOT NULL,
  `ultimos_digitos` varchar(4) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `webpay_amount` bigint unsigned DEFAULT NULL,
  `webpay_buy_order` varchar(26) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `webpay_session_id` varchar(61) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `cargo_despacho` int unsigned NOT NULL,
  `carrito_actualizado_en` datetime(6) NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `carro_compras_venta_webpay_buy_order_d0265944_uniq` (`webpay_buy_order`),
  UNIQUE KEY `carro_compras_venta_webpay_session_id_f7f06e8a_uniq` (`webpay_session_id`),
  UNIQUE KEY `carro_compras_venta_webpay_transaction_id_88e3367a_uniq` (`webpay_transaction_id`),
  KEY `carro_compras_venta_id_usuario_id_7e7fea23_fk_usuarios_` (`id_usuario_id`),
  CONSTRAINT `carro_compras_venta_id_usuario_id_7e7fea23_fk_usuarios_` FOREIGN KEY (`id_usuario_id`) REFERENCES `usuarios_usuario` (`id`),
  CONSTRAINT `carro_compras_venta_chk_1` CHECK ((`webpay_amount` >= 0)),
  CONSTRAINT `carro_compras_venta_chk_2` CHECK ((`cargo_despacho` >= 0)),
  CONSTRAINT `venta_total_no_negativo` CHECK ((`total_venta` >= 0))
) ENGINE=InnoDB AUTO_INCREMENT=17 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

DROP TABLE IF EXISTS `django_admin_log`;
CREATE TABLE `django_admin_log` (
  `id` int NOT NULL AUTO_INCREMENT,
  `action_time` datetime(6) NOT NULL,
  `object_id` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci,
  `object_repr` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `action_flag` smallint unsigned NOT NULL,
  `change_message` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `content_type_id` int DEFAULT NULL,
  `user_id` bigint NOT NULL,
  PRIMARY KEY (`id`),
  KEY `django_admin_log_content_type_id_c4bce8eb_fk_django_co` (`content_type_id`),
  KEY `django_admin_log_user_id_c564eba6_fk_usuarios_usuario_id` (`user_id`),
  CONSTRAINT `django_admin_log_content_type_id_c4bce8eb_fk_django_co` FOREIGN KEY (`content_type_id`) REFERENCES `django_content_type` (`id`),
  CONSTRAINT `django_admin_log_user_id_c564eba6_fk_usuarios_usuario_id` FOREIGN KEY (`user_id`) REFERENCES `usuarios_usuario` (`id`),
  CONSTRAINT `django_admin_log_chk_1` CHECK ((`action_flag` >= 0))
) ENGINE=InnoDB AUTO_INCREMENT=7 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

DROP TABLE IF EXISTS `django_content_type`;
CREATE TABLE `django_content_type` (
  `id` int NOT NULL AUTO_INCREMENT,
  `app_label` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `model` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `django_content_type_app_label_model_76bd3d3b_uniq` (`app_label`,`model`)
) ENGINE=InnoDB AUTO_INCREMENT=33 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

DROP TABLE IF EXISTS `django_migrations`;
CREATE TABLE `django_migrations` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `app` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `name` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `applied` datetime(6) NOT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=151 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

DROP TABLE IF EXISTS `django_session`;
CREATE TABLE `django_session` (
  `session_key` varchar(40) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `session_data` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `expire_date` datetime(6) NOT NULL,
  PRIMARY KEY (`session_key`),
  KEY `django_session_expire_date_a5c62663` (`expire_date`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

DROP TABLE IF EXISTS `maestros_apelacionmaestro`;
CREATE TABLE `maestros_apelacionmaestro` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `mensaje` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `estado` varchar(10) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `enviada_en` datetime(6) NOT NULL,
  `resuelta_en` datetime(6) DEFAULT NULL,
  `observacion_admin` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `perfil_id` bigint NOT NULL,
  `revisada_por_id` bigint DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `perfil_id` (`perfil_id`),
  KEY `maestros_apelacionma_revisada_por_id_94fce1c2_fk_usuarios_` (`revisada_por_id`),
  KEY `maestros_apelacionmaestro_estado_7d2da802` (`estado`),
  CONSTRAINT `maestros_apelacionma_perfil_id_75a0f8f1_fk_maestros_` FOREIGN KEY (`perfil_id`) REFERENCES `maestros_perfilmaestro` (`id`),
  CONSTRAINT `maestros_apelacionma_revisada_por_id_94fce1c2_fk_usuarios_` FOREIGN KEY (`revisada_por_id`) REFERENCES `usuarios_usuario` (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

DROP TABLE IF EXISTS `maestros_documentomaestro`;
CREATE TABLE `maestros_documentomaestro` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `tipo` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `archivo` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `estado_revision` varchar(12) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `observacion_admin` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `subido_en` datetime(6) NOT NULL,
  `actualizado_en` datetime(6) NOT NULL,
  `revisado_en` datetime(6) DEFAULT NULL,
  `perfil_id` bigint NOT NULL,
  `revisado_por_id` bigint DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `maestro_documento_tipo_unico` (`perfil_id`,`tipo`),
  KEY `maestros_documentoma_revisado_por_id_d7511e7a_fk_usuarios_` (`revisado_por_id`),
  KEY `maestros_documentomaestro_estado_revision_e601e63e` (`estado_revision`),
  CONSTRAINT `maestros_documentoma_perfil_id_34b28903_fk_maestros_` FOREIGN KEY (`perfil_id`) REFERENCES `maestros_perfilmaestro` (`id`),
  CONSTRAINT `maestros_documentoma_revisado_por_id_d7511e7a_fk_usuarios_` FOREIGN KEY (`revisado_por_id`) REFERENCES `usuarios_usuario` (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=3 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

DROP TABLE IF EXISTS `maestros_especialidad`;
CREATE TABLE `maestros_especialidad` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `nombre` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `descripcion` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `activa` tinyint(1) NOT NULL,
  `tipo_licencia` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `nombre` (`nombre`)
) ENGINE=InnoDB AUTO_INCREMENT=15 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

DROP TABLE IF EXISTS `maestros_imagentrabajorealizado`;
CREATE TABLE `maestros_imagentrabajorealizado` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `imagen` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `creada_en` datetime(6) NOT NULL,
  `trabajo_id` bigint NOT NULL,
  PRIMARY KEY (`id`),
  KEY `maestros_imagentraba_trabajo_id_10aeacfc_fk_maestros_` (`trabajo_id`),
  CONSTRAINT `maestros_imagentraba_trabajo_id_10aeacfc_fk_maestros_` FOREIGN KEY (`trabajo_id`) REFERENCES `maestros_trabajorealizado` (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=3 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

DROP TABLE IF EXISTS `maestros_licenciamaestro`;
CREATE TABLE `maestros_licenciamaestro` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `tipo_licencia` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `clase` varchar(1) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `numero_licencia` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `archivo` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `estado_revision` varchar(12) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `observacion_admin` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `subido_en` datetime(6) NOT NULL,
  `actualizado_en` datetime(6) NOT NULL,
  `revisado_en` datetime(6) DEFAULT NULL,
  `perfil_id` bigint NOT NULL,
  `revisado_por_id` bigint DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `maestro_licencia_tipo_unico` (`perfil_id`,`tipo_licencia`),
  KEY `maestros_licenciamae_revisado_por_id_568b8a44_fk_usuarios_` (`revisado_por_id`),
  KEY `maestros_licenciamaestro_estado_revision_e3cd1742` (`estado_revision`),
  CONSTRAINT `maestros_licenciamae_perfil_id_c3c9373b_fk_maestros_` FOREIGN KEY (`perfil_id`) REFERENCES `maestros_perfilmaestro` (`id`),
  CONSTRAINT `maestros_licenciamae_revisado_por_id_568b8a44_fk_usuarios_` FOREIGN KEY (`revisado_por_id`) REFERENCES `usuarios_usuario` (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=3 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

DROP TABLE IF EXISTS `maestros_observacionmaestro`;
CREATE TABLE `maestros_observacionmaestro` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `tipo` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `texto` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `creada_en` datetime(6) NOT NULL,
  `perfil_id` bigint NOT NULL,
  `registrada_por_id` bigint DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `maestros_observacion_perfil_id_53a3a19e_fk_maestros_` (`perfil_id`),
  KEY `maestros_observacion_registrada_por_id_8d39f48c_fk_usuarios_` (`registrada_por_id`),
  CONSTRAINT `maestros_observacion_perfil_id_53a3a19e_fk_maestros_` FOREIGN KEY (`perfil_id`) REFERENCES `maestros_perfilmaestro` (`id`),
  CONSTRAINT `maestros_observacion_registrada_por_id_8d39f48c_fk_usuarios_` FOREIGN KEY (`registrada_por_id`) REFERENCES `usuarios_usuario` (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

DROP TABLE IF EXISTS `maestros_perfilmaestro`;
CREATE TABLE `maestros_perfilmaestro` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `foto` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `descripcion_profesional` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `anos_experiencia` smallint unsigned NOT NULL,
  `comuna` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `zonas_trabajo` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `disponible` tinyint(1) NOT NULL,
  `estado` varchar(12) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `observacion_admin` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `fecha_aprobacion` datetime(6) DEFAULT NULL,
  `creado_en` datetime(6) NOT NULL,
  `actualizado_en` datetime(6) NOT NULL,
  `usuario_id` bigint NOT NULL,
  `region` varchar(2) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `usuario_id` (`usuario_id`),
  KEY `maestros_perfilmaestro_estado_0368a781` (`estado`),
  CONSTRAINT `maestros_perfilmaest_usuario_id_fe169bc4_fk_usuarios_` FOREIGN KEY (`usuario_id`) REFERENCES `usuarios_usuario` (`id`),
  CONSTRAINT `maestros_perfilmaestro_chk_1` CHECK ((`anos_experiencia` >= 0))
) ENGINE=InnoDB AUTO_INCREMENT=20 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

DROP TABLE IF EXISTS `maestros_perfilmaestro_especialidades`;
CREATE TABLE `maestros_perfilmaestro_especialidades` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `perfilmaestro_id` bigint NOT NULL,
  `especialidad_id` bigint NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `maestros_perfilmaestro_e_perfilmaestro_id_especia_ffc6e561_uniq` (`perfilmaestro_id`,`especialidad_id`),
  KEY `maestros_perfilmaest_especialidad_id_856f314a_fk_maestros_` (`especialidad_id`),
  CONSTRAINT `maestros_perfilmaest_especialidad_id_856f314a_fk_maestros_` FOREIGN KEY (`especialidad_id`) REFERENCES `maestros_especialidad` (`id`),
  CONSTRAINT `maestros_perfilmaest_perfilmaestro_id_7e999d67_fk_maestros_` FOREIGN KEY (`perfilmaestro_id`) REFERENCES `maestros_perfilmaestro` (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=17 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

DROP TABLE IF EXISTS `maestros_trabajorealizado`;
CREATE TABLE `maestros_trabajorealizado` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `titulo` varchar(150) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `descripcion` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `comuna` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `fecha` date DEFAULT NULL,
  `publicado` tinyint(1) NOT NULL,
  `creado_en` datetime(6) NOT NULL,
  `actualizado_en` datetime(6) NOT NULL,
  `maestro_id` bigint NOT NULL,
  PRIMARY KEY (`id`),
  KEY `maestros_trabajoreal_maestro_id_13469d74_fk_maestros_` (`maestro_id`),
  CONSTRAINT `maestros_trabajoreal_maestro_id_13469d74_fk_maestros_` FOREIGN KEY (`maestro_id`) REFERENCES `maestros_perfilmaestro` (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=24 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

DROP TABLE IF EXISTS `maestros_trabajorealizado_especialidades`;
CREATE TABLE `maestros_trabajorealizado_especialidades` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `trabajorealizado_id` bigint NOT NULL,
  `especialidad_id` bigint NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `maestros_trabajorealizad_trabajorealizado_id_espe_f51ed7d8_uniq` (`trabajorealizado_id`,`especialidad_id`),
  KEY `maestros_trabajoreal_especialidad_id_72638c77_fk_maestros_` (`especialidad_id`),
  CONSTRAINT `maestros_trabajoreal_especialidad_id_72638c77_fk_maestros_` FOREIGN KEY (`especialidad_id`) REFERENCES `maestros_especialidad` (`id`),
  CONSTRAINT `maestros_trabajoreal_trabajorealizado_id_151f2e69_fk_maestros_` FOREIGN KEY (`trabajorealizado_id`) REFERENCES `maestros_trabajorealizado` (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=7 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

DROP TABLE IF EXISTS `movimientos_loteinventario`;
CREATE TABLE `movimientos_loteinventario` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `lote` varchar(80) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `cantidad_disponible` int unsigned NOT NULL,
  `fecha_vencimiento` date NOT NULL,
  `referencia` varchar(120) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `creado_en` datetime(6) NOT NULL,
  `producto_id` bigint NOT NULL,
  `fecha_ingreso` date NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `lote_unico_por_producto` (`producto_id`,`lote`),
  CONSTRAINT `movimientos_loteinve_producto_id_5f2123a3_fk_productos` FOREIGN KEY (`producto_id`) REFERENCES `productos_producto` (`id`),
  CONSTRAINT `movimientos_loteinventario_chk_1` CHECK ((`cantidad_disponible` >= 0))
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

DROP TABLE IF EXISTS `movimientos_movimientoinventario`;
CREATE TABLE `movimientos_movimientoinventario` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `producto_id_original` bigint unsigned NOT NULL,
  `producto_nombre` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `producto_sku` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `categoria` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `marca` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `modelo` varchar(120) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `unidad_venta` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `precio_unitario` bigint unsigned NOT NULL,
  `tipo` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `estado` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `origen` varchar(30) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `cantidad_solicitada` int unsigned NOT NULL,
  `cantidad_movida` int unsigned NOT NULL,
  `cantidad_pendiente` int unsigned NOT NULL,
  `entrada` int unsigned NOT NULL,
  `salida` int unsigned NOT NULL,
  `stock_anterior` int unsigned DEFAULT NULL,
  `stock_resultante` int unsigned DEFAULT NULL,
  `referencia` varchar(120) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `observacion` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `cambios` json NOT NULL,
  `clave_idempotencia` varchar(150) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `creado_en` datetime(6) NOT NULL,
  `producto_id` bigint DEFAULT NULL,
  `responsable_id` bigint DEFAULT NULL,
  `proveedor_nombre` varchar(160) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `clave_idempotencia` (`clave_idempotencia`),
  KEY `movimientos_movimien_producto_id_0cc2ed87_fk_productos` (`producto_id`),
  KEY `movimientos_movimien_responsable_id_09bbcc7b_fk_usuarios_` (`responsable_id`),
  KEY `movimientos_movimientoinventario_producto_id_original_53282739` (`producto_id_original`),
  KEY `movimientos_movimientoinventario_tipo_e613ef59` (`tipo`),
  KEY `movimientos_movimientoinventario_estado_a3e1adf5` (`estado`),
  KEY `movimientos_movimientoinventario_origen_cc51ced0` (`origen`),
  KEY `movimientos_movimientoinventario_creado_en_44093434` (`creado_en`),
  KEY `movimientos_product_821afc_idx` (`producto_id_original`,`creado_en` DESC),
  KEY `movimientos_origen_5cae79_idx` (`origen`,`estado`,`creado_en` DESC),
  CONSTRAINT `movimientos_movimien_producto_id_0cc2ed87_fk_productos` FOREIGN KEY (`producto_id`) REFERENCES `productos_producto` (`id`),
  CONSTRAINT `movimientos_movimien_responsable_id_09bbcc7b_fk_usuarios_` FOREIGN KEY (`responsable_id`) REFERENCES `usuarios_usuario` (`id`),
  CONSTRAINT `movimientos_movimientoinventario_chk_1` CHECK ((`producto_id_original` >= 0)),
  CONSTRAINT `movimientos_movimientoinventario_chk_2` CHECK ((`precio_unitario` >= 0)),
  CONSTRAINT `movimientos_movimientoinventario_chk_3` CHECK ((`cantidad_solicitada` >= 0)),
  CONSTRAINT `movimientos_movimientoinventario_chk_4` CHECK ((`cantidad_movida` >= 0)),
  CONSTRAINT `movimientos_movimientoinventario_chk_5` CHECK ((`cantidad_pendiente` >= 0)),
  CONSTRAINT `movimientos_movimientoinventario_chk_6` CHECK ((`entrada` >= 0)),
  CONSTRAINT `movimientos_movimientoinventario_chk_7` CHECK ((`salida` >= 0)),
  CONSTRAINT `movimientos_movimientoinventario_chk_8` CHECK ((`stock_anterior` >= 0)),
  CONSTRAINT `movimientos_movimientoinventario_chk_9` CHECK ((`stock_resultante` >= 0))
) ENGINE=InnoDB AUTO_INCREMENT=398 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

DROP TABLE IF EXISTS `productos_detallerecepcionreposicion`;
CREATE TABLE `productos_detallerecepcionreposicion` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `cantidad_recibida` int unsigned NOT NULL,
  `resultado` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `motivo` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `detalle_solicitud_id` bigint NOT NULL,
  `recepcion_id` bigint NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `recepcion_detalle_solicitud_unico` (`recepcion_id`,`detalle_solicitud_id`),
  KEY `productos_detallerec_detalle_solicitud_id_107d0b90_fk_productos` (`detalle_solicitud_id`),
  CONSTRAINT `productos_detallerec_detalle_solicitud_id_107d0b90_fk_productos` FOREIGN KEY (`detalle_solicitud_id`) REFERENCES `productos_detallesolicitudreposicion` (`id`),
  CONSTRAINT `productos_detallerec_recepcion_id_87798ab3_fk_productos` FOREIGN KEY (`recepcion_id`) REFERENCES `productos_recepcionreposicion` (`id`),
  CONSTRAINT `productos_detallerecepcionreposicion_chk_1` CHECK ((`cantidad_recibida` >= 0))
) ENGINE=InnoDB AUTO_INCREMENT=8 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

DROP TABLE IF EXISTS `productos_detallesolicitudreposicion`;
CREATE TABLE `productos_detallesolicitudreposicion` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `cantidad_solicitada` int unsigned NOT NULL,
  `stock_al_solicitar` int unsigned NOT NULL,
  `producto_id` bigint NOT NULL,
  `solicitud_id` bigint NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `reposicion_producto_unico_por_solicitud` (`solicitud_id`,`producto_id`),
  KEY `productos_detallesol_producto_id_a2a7fdcf_fk_productos` (`producto_id`),
  CONSTRAINT `productos_detallesol_producto_id_a2a7fdcf_fk_productos` FOREIGN KEY (`producto_id`) REFERENCES `productos_producto` (`id`),
  CONSTRAINT `productos_detallesol_solicitud_id_7e489b68_fk_productos` FOREIGN KEY (`solicitud_id`) REFERENCES `productos_solicitudreposicion` (`id`),
  CONSTRAINT `productos_detallesolicitudreposicion_chk_1` CHECK ((`cantidad_solicitada` >= 0)),
  CONSTRAINT `productos_detallesolicitudreposicion_chk_2` CHECK ((`stock_al_solicitar` >= 0))
) ENGINE=InnoDB AUTO_INCREMENT=15 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

DROP TABLE IF EXISTS `productos_historialprecio`;
CREATE TABLE `productos_historialprecio` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `precio_anterior` int NOT NULL,
  `precio_nuevo` int NOT NULL,
  `fecha` datetime(6) NOT NULL,
  `producto_id` bigint NOT NULL,
  PRIMARY KEY (`id`),
  KEY `productos_historialp_producto_id_9b896e0d_fk_productos` (`producto_id`),
  CONSTRAINT `productos_historialp_producto_id_9b896e0d_fk_productos` FOREIGN KEY (`producto_id`) REFERENCES `productos_producto` (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=8 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

DROP TABLE IF EXISTS `productos_producto`;
CREATE TABLE `productos_producto` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `nombre` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `descripcion` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `precio` int NOT NULL,
  `imagen` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `stock` int unsigned NOT NULL,
  `categoria` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `activo` tinyint(1) NOT NULL,
  `marca` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `modelo` varchar(120) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `unidad_venta` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `contenido` decimal(10,3) DEFAULT NULL,
  `unidad_contenido` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `tipo_calculo` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `rendimiento` decimal(10,3) DEFAULT NULL,
  `unidad_rendimiento` varchar(30) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `capas_recomendadas` smallint unsigned DEFAULT NULL,
  `porcentaje_desperdicio` decimal(5,2) NOT NULL,
  `uso_recomendado` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `especificaciones` json NOT NULL DEFAULT (_utf8mb4'{}'),
  `informacion_tecnica_verificada` tinyint(1) NOT NULL,
  `color` varchar(80) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `color_hex` varchar(7) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `stock_minimo` int unsigned NOT NULL,
  `proveedor_id` bigint DEFAULT NULL,
  `ambiente_uso` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `superficies_compatibles` json NOT NULL DEFAULT (_utf8mb4'[]'),
  `tipo_pintura` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `terminacion` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `propiedades_pintura` json NOT NULL DEFAULT (_utf8mb4'[]'),
  `preparaciones_recomendadas` json NOT NULL DEFAULT (_utf8mb4'[]'),
  `secado_tacto_horas` decimal(6,2) DEFAULT NULL,
  `repintado_min_horas` decimal(6,2) DEFAULT NULL,
  `repintado_max_horas` decimal(6,2) DEFAULT NULL,
  `sku` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `controla_vencimiento` tinyint(1) NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `sku` (`sku`),
  KEY `productos_producto_proveedor_id_3ef13ee3_fk_productos` (`proveedor_id`),
  CONSTRAINT `productos_producto_proveedor_id_3ef13ee3_fk_productos` FOREIGN KEY (`proveedor_id`) REFERENCES `productos_proveedor` (`id`),
  CONSTRAINT `producto_contenido_positivo` CHECK (((`contenido` is null) or (`contenido` > 0))),
  CONSTRAINT `producto_desperdicio_valido` CHECK (((`porcentaje_desperdicio` >= 0) and (`porcentaje_desperdicio` <= 50))),
  CONSTRAINT `producto_precio_positivo` CHECK ((`precio` > 0)),
  CONSTRAINT `producto_rendimiento_positivo` CHECK (((`rendimiento` is null) or (`rendimiento` > 0))),
  CONSTRAINT `producto_stock_no_negativo` CHECK ((`stock` >= 0)),
  CONSTRAINT `productos_producto_chk_1` CHECK ((`stock` >= 0)),
  CONSTRAINT `productos_producto_chk_2` CHECK ((`capas_recomendadas` >= 0)),
  CONSTRAINT `productos_producto_chk_3` CHECK ((`stock_minimo` >= 0))
) ENGINE=InnoDB AUTO_INCREMENT=576 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

DROP TABLE IF EXISTS `productos_proveedor`;
CREATE TABLE `productos_proveedor` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `nombre` varchar(160) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `nombre_contacto` varchar(160) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `email` varchar(254) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `telefono` varchar(40) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `activo` tinyint(1) NOT NULL,
  `creado_en` datetime(6) NOT NULL,
  `actualizado_en` datetime(6) NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `nombre` (`nombre`)
) ENGINE=InnoDB AUTO_INCREMENT=3 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

DROP TABLE IF EXISTS `productos_recepcionreposicion`;
CREATE TABLE `productos_recepcionreposicion` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `estado` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `observaciones` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `recibida_en` datetime(6) NOT NULL,
  `recibida_por_id` bigint NOT NULL,
  `solicitud_id` bigint NOT NULL,
  `clave_idempotencia` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `productos_recepcionreposicion_clave_idempotencia_84e695f1_uniq` (`clave_idempotencia`),
  KEY `productos_recepcionr_recibida_por_id_721498ef_fk_usuarios_` (`recibida_por_id`),
  KEY `productos_recepcionr_solicitud_id_c9768db7_fk_productos` (`solicitud_id`),
  CONSTRAINT `productos_recepcionr_recibida_por_id_721498ef_fk_usuarios_` FOREIGN KEY (`recibida_por_id`) REFERENCES `usuarios_usuario` (`id`),
  CONSTRAINT `productos_recepcionr_solicitud_id_c9768db7_fk_productos` FOREIGN KEY (`solicitud_id`) REFERENCES `productos_solicitudreposicion` (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=6 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

DROP TABLE IF EXISTS `productos_solicitudreposicion`;
CREATE TABLE `productos_solicitudreposicion` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `estado` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `email_destino` varchar(254) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `asunto` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `observaciones` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `error_envio` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `creada_en` datetime(6) NOT NULL,
  `enviada_en` datetime(6) DEFAULT NULL,
  `recibida_en` datetime(6) DEFAULT NULL,
  `creada_por_id` bigint NOT NULL,
  `proveedor_id` bigint NOT NULL,
  PRIMARY KEY (`id`),
  KEY `productos_solicitudr_creada_por_id_ff1355a7_fk_usuarios_` (`creada_por_id`),
  KEY `productos_solicitudr_proveedor_id_8ad42eed_fk_productos` (`proveedor_id`),
  CONSTRAINT `productos_solicitudr_creada_por_id_ff1355a7_fk_usuarios_` FOREIGN KEY (`creada_por_id`) REFERENCES `usuarios_usuario` (`id`),
  CONSTRAINT `productos_solicitudr_proveedor_id_8ad42eed_fk_productos` FOREIGN KEY (`proveedor_id`) REFERENCES `productos_proveedor` (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=8 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

DROP TABLE IF EXISTS `usuarios_usuario`;
CREATE TABLE `usuarios_usuario` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `password` varchar(128) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `last_login` datetime(6) DEFAULT NULL,
  `is_superuser` tinyint(1) NOT NULL,
  `username` varchar(150) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `first_name` varchar(150) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `last_name` varchar(150) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `email` varchar(254) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `is_staff` tinyint(1) NOT NULL,
  `is_active` tinyint(1) NOT NULL,
  `date_joined` datetime(6) NOT NULL,
  `rut` varchar(12) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `telefono` varchar(15) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `email_confirmado` tinyint(1) NOT NULL,
  `activacion_expira_en` datetime(6) DEFAULT NULL,
  `correo_activacion_enviado_en` datetime(6) DEFAULT NULL,
  `rol` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `username` (`username`),
  UNIQUE KEY `rut` (`rut`),
  UNIQUE KEY `usuarios_usuario_email_0a82e5f9_uniq` (`email`)
) ENGINE=InnoDB AUTO_INCREMENT=11 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

DROP TABLE IF EXISTS `usuarios_usuario_groups`;
CREATE TABLE `usuarios_usuario_groups` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `usuario_id` bigint NOT NULL,
  `group_id` int NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `usuarios_usuario_groups_usuario_id_group_id_4ed5b09e_uniq` (`usuario_id`,`group_id`),
  KEY `usuarios_usuario_groups_group_id_e77f6dcf_fk_auth_group_id` (`group_id`),
  CONSTRAINT `usuarios_usuario_gro_usuario_id_7a34077f_fk_usuarios_` FOREIGN KEY (`usuario_id`) REFERENCES `usuarios_usuario` (`id`),
  CONSTRAINT `usuarios_usuario_groups_group_id_e77f6dcf_fk_auth_group_id` FOREIGN KEY (`group_id`) REFERENCES `auth_group` (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

DROP TABLE IF EXISTS `usuarios_usuario_user_permissions`;
CREATE TABLE `usuarios_usuario_user_permissions` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `usuario_id` bigint NOT NULL,
  `permission_id` int NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `usuarios_usuario_user_pe_usuario_id_permission_id_217cadcd_uniq` (`usuario_id`,`permission_id`),
  KEY `usuarios_usuario_use_permission_id_4e5c0f2f_fk_auth_perm` (`permission_id`),
  CONSTRAINT `usuarios_usuario_use_permission_id_4e5c0f2f_fk_auth_perm` FOREIGN KEY (`permission_id`) REFERENCES `auth_permission` (`id`),
  CONSTRAINT `usuarios_usuario_use_usuario_id_60aeea80_fk_usuarios_` FOREIGN KEY (`usuario_id`) REFERENCES `usuarios_usuario` (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

SET FOREIGN_KEY_CHECKS = 1;
