USE [PROYECTOLOTEDEAUTOS]
GO
/****** Object:  Table [dbo].[Agencia]    Script Date: 10/22/2026 3:39:55 AM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[Agencia](
	[IdAgencia] [int] NOT NULL,
	[NombreAgencia] [varchar](50) NULL,
	[CalleNum] [varchar](50) NULL,
	[Telefono] [varchar](50) NULL,
	[IdCiudad_fk] [int] NULL,
 CONSTRAINT [PK_Agencia] PRIMARY KEY CLUSTERED 
(
	[IdAgencia] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
GO
/****** Object:  Table [dbo].[Automovil]    Script Date: 10/22/2026 3:39:56 AM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[Automovil](
	[IdAuto] [int] NOT NULL,
	[Anio] [int] NULL,
	[KM] [int] NULL,
	[Nserie] [varchar](50) NULL,
	[Combustible] [varchar](50) NULL,
	[Version] [varchar](50) NULL,
	[IdModelo_fk] [int] NULL,
	[IdColor_fk] [int] NULL,
	[IdEstatusAuto_fk] [int] NULL,
	[IdTransmision_fk] [int] NULL,
 CONSTRAINT [PK_Automovil] PRIMARY KEY CLUSTERED 
(
	[IdAuto] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
GO
/****** Object:  Table [dbo].[AutoPublicacion]    Script Date: 10/22/2026 3:39:56 AM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[AutoPublicacion](
	[IdAutoPublicacion] [int] NOT NULL,
	[IdAuto_fk] [int] NULL,
	[IdPublicacion_fk] [int] NULL,
 CONSTRAINT [PK_AutoPublicacion] PRIMARY KEY CLUSTERED 
(
	[IdAutoPublicacion] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
GO
/****** Object:  Table [dbo].[Avaluo]    Script Date: 10/22/2026 3:39:56 AM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[Avaluo](
	[IdAvaluo] [int] NOT NULL,
	[FechaAvaluo] [varchar](50) NULL,
	[PrecioOfertado] [varchar](50) NULL,
	[DictamenTecnico] [varchar](50) NULL,
	[IdEmpleado_fk] [int] NULL,
 CONSTRAINT [PK_Avaluo] PRIMARY KEY CLUSTERED 
(
	[IdAvaluo] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
GO
/****** Object:  Table [dbo].[Ciudad]    Script Date: 10/22/2026 3:39:56 AM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[Ciudad](
	[IdCiudad] [int] NOT NULL,
	[NombreCiudad] [varchar](50) NULL,
	[IdEstado_fk] [int] NULL,
 CONSTRAINT [PK_Ciudad] PRIMARY KEY CLUSTERED 
(
	[IdCiudad] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
GO
/****** Object:  Table [dbo].[Cliente]    Script Date: 10/22/2026 3:39:56 AM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[Cliente](
	[IdCliente] [int] NOT NULL,
	[Nombre] [varchar](50) NULL,
	[ApellidoPaterno] [varchar](50) NULL,
	[ApellidoMaterno] [varchar](50) NULL,
	[Telefono] [varchar](50) NULL,
	[FechaRegistro] [date] NULL,
 CONSTRAINT [PK_Cliente] PRIMARY KEY CLUSTERED 
(
	[IdCliente] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
GO
/****** Object:  Table [dbo].[Color]    Script Date: 10/22/2026 3:39:56 AM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[Color](
	[IdColor] [int] NOT NULL,
	[NombreColor] [varchar](50) NULL,
 CONSTRAINT [PK_Color] PRIMARY KEY CLUSTERED 
(
	[IdColor] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
GO
/****** Object:  Table [dbo].[Empleado]    Script Date: 10/22/2026 3:39:56 AM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[Empleado](
	[IdEmpleado] [int] NOT NULL,
	[Nombre] [varchar](50) NULL,
	[Apellido] [varchar](50) NULL,
	[Nseguro] [varchar](50) NULL,
 CONSTRAINT [PK_Empleado] PRIMARY KEY CLUSTERED 
(
	[IdEmpleado] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
GO
/****** Object:  Table [dbo].[Estado]    Script Date: 10/22/2026 3:39:56 AM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[Estado](
	[IdEstado] [int] NOT NULL,
	[NombreEstado] [varchar](50) NULL,
	[IdPais_fk] [int] NULL,
 CONSTRAINT [PK_Estado] PRIMARY KEY CLUSTERED 
(
	[IdEstado] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
GO
/****** Object:  Table [dbo].[EstatusAuto]    Script Date: 10/22/2026 3:39:56 AM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[EstatusAuto](
	[IdEstatusAuto] [int] NOT NULL,
	[DescripconEstatusAuto] [varchar](50) NULL,
 CONSTRAINT [PK_EstatusAuto] PRIMARY KEY CLUSTERED 
(
	[IdEstatusAuto] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
GO
/****** Object:  Table [dbo].[EstatusAvaluo1]    Script Date: 10/22/2026 3:39:56 AM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[EstatusAvaluo1](
	[IdEstatusAvaluo] [int] NOT NULL,
	[DescripcionEstatusAva] [varchar](50) NULL,
	[IdAvaluo_fk] [int] NULL,
 CONSTRAINT [PK_EstatusAvaluo1] PRIMARY KEY CLUSTERED 
(
	[IdEstatusAvaluo] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
GO
/****** Object:  Table [dbo].[FotoAuto]    Script Date: 10/22/2026 3:39:56 AM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[FotoAuto](
	[IdFotoAuto] [int] NOT NULL,
	[UrlFoto] [varchar](50) NULL,
	[Orden] [varchar](50) NULL,
	[IdAuto_fk] [int] NULL,
 CONSTRAINT [PK_FotoAuto] PRIMARY KEY CLUSTERED 
(
	[IdFotoAuto] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
GO
/****** Object:  Table [dbo].[Marca]    Script Date: 10/22/2026 3:39:56 AM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[Marca](
	[IdMarca] [int] NOT NULL,
	[NombreMarca] [varchar](50) NULL,
 CONSTRAINT [PK_Marca] PRIMARY KEY CLUSTERED 
(
	[IdMarca] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
GO
/****** Object:  Table [dbo].[Modelo]    Script Date: 10/22/2026 3:39:56 AM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[Modelo](
	[IdModelo] [int] NOT NULL,
	[NombreModelo] [varchar](50) NULL,
	[IdMarca_fk] [int] NULL,
 CONSTRAINT [PK_Modelo] PRIMARY KEY CLUSTERED 
(
	[IdModelo] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
GO
/****** Object:  Table [dbo].[OrdenPieza]    Script Date: 10/22/2026 3:39:56 AM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[OrdenPieza](
	[IdOrdenPieza] [int] NOT NULL,
	[Cantidad] [int] NULL,
	[IdPieza_fk] [int] NULL,
	[IdOrdenReparacion_fk] [int] NULL,
 CONSTRAINT [PK_OrdenPieza] PRIMARY KEY CLUSTERED 
(
	[IdOrdenPieza] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
GO
/****** Object:  Table [dbo].[OrdenReparacion]    Script Date: 10/22/2026 3:39:56 AM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[OrdenReparacion](
	[IdOrdenReparacion] [int] NOT NULL,
	[Norden] [int] NULL,
	[Fecha] [date] NULL,
	[Total] [int] NULL,
	[IdCliente_fk] [int] NULL,
	[IdEmpleado_fk] [int] NULL,
	[IdAuto_fk] [int] NULL,
 CONSTRAINT [PK_OrdenReparacion] PRIMARY KEY CLUSTERED 
(
	[IdOrdenReparacion] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
GO
/****** Object:  Table [dbo].[Pais]    Script Date: 10/22/2026 3:39:56 AM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[Pais](
	[IdPais] [int] NOT NULL,
	[NombrePais] [varchar](50) NULL,
 CONSTRAINT [PK_Pais] PRIMARY KEY CLUSTERED 
(
	[IdPais] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
GO
/****** Object:  Table [dbo].[Pieza]    Script Date: 10/22/2026 3:39:56 AM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[Pieza](
	[IdPieza] [int] NOT NULL,
	[Nombre] [varchar](50) NULL,
	[Unidad] [varchar](50) NULL,
	[Medida] [float] NULL,
 CONSTRAINT [PK_Pieza] PRIMARY KEY CLUSTERED 
(
	[IdPieza] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
GO
/****** Object:  Table [dbo].[Publicacion]    Script Date: 10/22/2026 3:39:56 AM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[Publicacion](
	[IdPublicacion] [int] NOT NULL,
	[FechaInicio] [date] NULL,
	[PrecioPublicado] [float] NULL,
	[Estatus] [varchar](50) NULL,
	[FechaFin] [date] NULL,
	[Titulo] [varchar](50) NULL,
	[Descripcion] [varchar](50) NULL,
 CONSTRAINT [PK_Publicacion] PRIMARY KEY CLUSTERED 
(
	[IdPublicacion] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
GO
/****** Object:  Table [dbo].[RevisionAvaluo]    Script Date: 10/22/2026 3:39:56 AM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[RevisionAvaluo](
	[IdRevisionAvaluo] [int] NOT NULL,
	[Categoria] [varchar](50) NULL,
	[Calificacion] [int] NULL,
	[Observacion] [varchar](50) NULL,
	[IdAvaluo_fk] [int] NULL,
 CONSTRAINT [PK_RevisionAvaluo] PRIMARY KEY CLUSTERED 
(
	[IdRevisionAvaluo] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
GO
/****** Object:  Table [dbo].[TipoEmpleado]    Script Date: 10/22/2026 3:39:56 AM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[TipoEmpleado](
	[IdTipoE] [int] NOT NULL,
	[NombreTipo] [varchar](50) NULL,
	[IdEmpleado_fk] [int] NULL,
 CONSTRAINT [PK_TipoEmpleado] PRIMARY KEY CLUSTERED 
(
	[IdTipoE] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
GO
/****** Object:  Table [dbo].[Transmision]    Script Date: 10/22/2026 3:39:56 AM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[Transmision](
	[IdTransmision] [int] NOT NULL,
	[NombreTransmision] [varchar](50) NULL,
 CONSTRAINT [PK_Transmision] PRIMARY KEY CLUSTERED 
(
	[IdTransmision] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
GO
INSERT [dbo].[Agencia] ([IdAgencia], [NombreAgencia], [CalleNum], [Telefono], [IdCiudad_fk]) VALUES (1, N'AutoNova Guadalajara', N'Av. Vallarta 1520', N'3312456781', 1)
INSERT [dbo].[Agencia] ([IdAgencia], [NombreAgencia], [CalleNum], [Telefono], [IdCiudad_fk]) VALUES (2, N'Motores del Valle', N'Av. Patria 245', N'3315872046', 2)
INSERT [dbo].[Agencia] ([IdAgencia], [NombreAgencia], [CalleNum], [Telefono], [IdCiudad_fk]) VALUES (3, N'Autos Costa Azul', N'Av. Francisco Medina 780', N'3221648953', 3)
INSERT [dbo].[Agencia] ([IdAgencia], [NombreAgencia], [CalleNum], [Telefono], [IdCiudad_fk]) VALUES (4, N'Monterrey Motors', N'Av. Constitución 450', N'8117284615', 4)
INSERT [dbo].[Agencia] ([IdAgencia], [NombreAgencia], [CalleNum], [Telefono], [IdCiudad_fk]) VALUES (5, N'Autos San Nicolás', N'Av. Universidad 320', N'8181958274', 5)
INSERT [dbo].[Agencia] ([IdAgencia], [NombreAgencia], [CalleNum], [Telefono], [IdCiudad_fk]) VALUES (6, N'Capital Automotriz', N'Av. Insurgentes Sur 850', N'5518261943', 6)
INSERT [dbo].[Agencia] ([IdAgencia], [NombreAgencia], [CalleNum], [Telefono], [IdCiudad_fk]) VALUES (7, N'Puebla Car Center', N'Blvd. Atlixco 640', N'2224175826', 7)
INSERT [dbo].[Agencia] ([IdAgencia], [NombreAgencia], [CalleNum], [Telefono], [IdCiudad_fk]) VALUES (8, N'Bajío Autos', N'Blvd. Adolfo López Mateos 920', N'4775928461', 8)
INSERT [dbo].[Agencia] ([IdAgencia], [NombreAgencia], [CalleNum], [Telefono], [IdCiudad_fk]) VALUES (9, N'Mérida Motor House', N'Paseo de Montejo 310', N'9991647295', 9)
INSERT [dbo].[Agencia] ([IdAgencia], [NombreAgencia], [CalleNum], [Telefono], [IdCiudad_fk]) VALUES (10, N'Querétaro Automotores', N'Av. Constituyentes 560', N'4422751846', 10)
INSERT [dbo].[Agencia] ([IdAgencia], [NombreAgencia], [CalleNum], [Telefono], [IdCiudad_fk]) VALUES (11, N'Chihuahua Car Plaza', N'Periférico de la Juventud 710', N'6148642573', 11)
INSERT [dbo].[Agencia] ([IdAgencia], [NombreAgencia], [CalleNum], [Telefono], [IdCiudad_fk]) VALUES (12, N'Sonora Autos', N'Blvd. Kino 425', N'6629576418', 12)
INSERT [dbo].[Agencia] ([IdAgencia], [NombreAgencia], [CalleNum], [Telefono], [IdCiudad_fk]) VALUES (13, N'Veracruz Motor Center', N'Av. Miguel Alemán 630', N'2294819265', 13)
INSERT [dbo].[Agencia] ([IdAgencia], [NombreAgencia], [CalleNum], [Telefono], [IdCiudad_fk]) VALUES (14, N'Pacific Auto Group', N'Sunset Blvd. 1200', N'2137628154', 14)
INSERT [dbo].[Agencia] ([IdAgencia], [NombreAgencia], [CalleNum], [Telefono], [IdCiudad_fk]) VALUES (15, N'San Diego Cars', N'Harbor Drive 840', N'6191946287', 15)
INSERT [dbo].[Agencia] ([IdAgencia], [NombreAgencia], [CalleNum], [Telefono], [IdCiudad_fk]) VALUES (16, N'Houston Auto Mall', N'Westheimer Road 950', N'7138254716', 16)
INSERT [dbo].[Agencia] ([IdAgencia], [NombreAgencia], [CalleNum], [Telefono], [IdCiudad_fk]) VALUES (17, N'Dallas Motor Point', N'Main Street 520', N'2144169583', 17)
INSERT [dbo].[Agencia] ([IdAgencia], [NombreAgencia], [CalleNum], [Telefono], [IdCiudad_fk]) VALUES (18, N'Miami Auto House', N'Biscayne Blvd. 680', N'3059271648', 18)
INSERT [dbo].[Agencia] ([IdAgencia], [NombreAgencia], [CalleNum], [Telefono], [IdCiudad_fk]) VALUES (19, N'Phoenix Motors', N'Camelback Road 430', N'6025182764', 19)
INSERT [dbo].[Agencia] ([IdAgencia], [NombreAgencia], [CalleNum], [Telefono], [IdCiudad_fk]) VALUES (20, N'Empire Auto Center', N'Broadway 750', N'2126294851', 20)
INSERT [dbo].[Agencia] ([IdAgencia], [NombreAgencia], [CalleNum], [Telefono], [IdCiudad_fk]) VALUES (21, N'Toronto Auto Plaza', N'Yonge Street 620', N'4167841962', 21)
INSERT [dbo].[Agencia] ([IdAgencia], [NombreAgencia], [CalleNum], [Telefono], [IdCiudad_fk]) VALUES (22, N'Ottawa Motor House', N'Bank Street 410', N'6139165728', 22)
INSERT [dbo].[Agencia] ([IdAgencia], [NombreAgencia], [CalleNum], [Telefono], [IdCiudad_fk]) VALUES (23, N'Montreal Autos', N'Rue Sainte-Catherine 560', N'5145286173', 23)
INSERT [dbo].[Agencia] ([IdAgencia], [NombreAgencia], [CalleNum], [Telefono], [IdCiudad_fk]) VALUES (24, N'Calgary Car Center', N'17 Avenue SW 380', N'4036719425', 24)
INSERT [dbo].[Agencia] ([IdAgencia], [NombreAgencia], [CalleNum], [Telefono], [IdCiudad_fk]) VALUES (25, N'Bavaria Autohaus', N'Leopoldstraße 250', N'8912857194', 25)
INSERT [dbo].[Agencia] ([IdAgencia], [NombreAgencia], [CalleNum], [Telefono], [IdCiudad_fk]) VALUES (26, N'Berlin Motor Haus', N'Friedrichstraße 470', N'3084926175', 26)
INSERT [dbo].[Agencia] ([IdAgencia], [NombreAgencia], [CalleNum], [Telefono], [IdCiudad_fk]) VALUES (27, N'Tokyo Auto Plaza', N'Shibuya 2-15', N'8137528641', 27)
INSERT [dbo].[Agencia] ([IdAgencia], [NombreAgencia], [CalleNum], [Telefono], [IdCiudad_fk]) VALUES (28, N'Osaka Motor Center', N'Namba 3-20', N'6634681532', 28)
INSERT [dbo].[Agencia] ([IdAgencia], [NombreAgencia], [CalleNum], [Telefono], [IdCiudad_fk]) VALUES (29, N'São Paulo Autos', N'Avenida Paulista 900', N'1135792468', 29)
INSERT [dbo].[Agencia] ([IdAgencia], [NombreAgencia], [CalleNum], [Telefono], [IdCiudad_fk]) VALUES (30, N'Madrid Motor Center', N'Calle de Alcalá 520', N'9156823471', 30)
GO
INSERT [dbo].[Automovil] ([IdAuto], [Anio], [KM], [Nserie], [Combustible], [Version], [IdModelo_fk], [IdColor_fk], [IdEstatusAuto_fk], [IdTransmision_fk]) VALUES (1, 2022, 35000, N'AUT000001', N'Gasolina', N'LE', 1, 1, 1, 2)
INSERT [dbo].[Automovil] ([IdAuto], [Anio], [KM], [Nserie], [Combustible], [Version], [IdModelo_fk], [IdColor_fk], [IdEstatusAuto_fk], [IdTransmision_fk]) VALUES (2, 2021, 48000, N'AUT000002', N'Gasolina', N'Sense', 3, 2, 1, 1)
INSERT [dbo].[Automovil] ([IdAuto], [Anio], [KM], [Nserie], [Combustible], [Version], [IdModelo_fk], [IdColor_fk], [IdEstatusAuto_fk], [IdTransmision_fk]) VALUES (3, 2023, 22000, N'AUT000003', N'Gasolina', N'LT', 5, 3, 3, 2)
INSERT [dbo].[Automovil] ([IdAuto], [Anio], [KM], [Nserie], [Combustible], [Version], [IdModelo_fk], [IdColor_fk], [IdEstatusAuto_fk], [IdTransmision_fk]) VALUES (4, 2020, 65000, N'AUT000004', N'Gasolina', N'Comfortline', 7, 4, 1, 1)
INSERT [dbo].[Automovil] ([IdAuto], [Anio], [KM], [Nserie], [Combustible], [Version], [IdModelo_fk], [IdColor_fk], [IdEstatusAuto_fk], [IdTransmision_fk]) VALUES (5, 2022, 31000, N'AUT000005', N'Gasolina', N'EcoBoost', 9, 5, 1, 2)
INSERT [dbo].[Automovil] ([IdAuto], [Anio], [KM], [Nserie], [Combustible], [Version], [IdModelo_fk], [IdColor_fk], [IdEstatusAuto_fk], [IdTransmision_fk]) VALUES (6, 2021, 42000, N'AUT000006', N'Gasolina', N'Touring', 11, 6, 2, 2)
INSERT [dbo].[Automovil] ([IdAuto], [Anio], [KM], [Nserie], [Combustible], [Version], [IdModelo_fk], [IdColor_fk], [IdEstatusAuto_fk], [IdTransmision_fk]) VALUES (7, 2023, 18000, N'AUT000007', N'Gasolina', N'i Sport', 13, 7, 1, 2)
INSERT [dbo].[Automovil] ([IdAuto], [Anio], [KM], [Nserie], [Combustible], [Version], [IdModelo_fk], [IdColor_fk], [IdEstatusAuto_fk], [IdTransmision_fk]) VALUES (8, 2022, 27000, N'AUT000008', N'Gasolina', N'GLS', 15, 8, 1, 2)
INSERT [dbo].[Automovil] ([IdAuto], [Anio], [KM], [Nserie], [Combustible], [Version], [IdModelo_fk], [IdColor_fk], [IdEstatusAuto_fk], [IdTransmision_fk]) VALUES (9, 2021, 39000, N'AUT000009', N'Gasolina', N'EX', 17, 9, 3, 2)
INSERT [dbo].[Automovil] ([IdAuto], [Anio], [KM], [Nserie], [Combustible], [Version], [IdModelo_fk], [IdColor_fk], [IdEstatusAuto_fk], [IdTransmision_fk]) VALUES (10, 2020, 57000, N'AUT000010', N'Gasolina', N'320i', 19, 10, 1, 2)
INSERT [dbo].[Automovil] ([IdAuto], [Anio], [KM], [Nserie], [Combustible], [Version], [IdModelo_fk], [IdColor_fk], [IdEstatusAuto_fk], [IdTransmision_fk]) VALUES (11, 2023, 16000, N'AUT000011', N'Gasolina', N'C200', 21, 11, 1, 2)
INSERT [dbo].[Automovil] ([IdAuto], [Anio], [KM], [Nserie], [Combustible], [Version], [IdModelo_fk], [IdColor_fk], [IdEstatusAuto_fk], [IdTransmision_fk]) VALUES (12, 2022, 29000, N'AUT000012', N'Gasolina', N'S line', 23, 12, 1, 2)
INSERT [dbo].[Automovil] ([IdAuto], [Anio], [KM], [Nserie], [Combustible], [Version], [IdModelo_fk], [IdColor_fk], [IdEstatusAuto_fk], [IdTransmision_fk]) VALUES (13, 2021, 44000, N'AUT000013', N'Gasolina', N'GLX', 25, 13, 1, 1)
INSERT [dbo].[Automovil] ([IdAuto], [Anio], [KM], [Nserie], [Combustible], [Version], [IdModelo_fk], [IdColor_fk], [IdEstatusAuto_fk], [IdTransmision_fk]) VALUES (14, 2023, 12000, N'AUT000014', N'Gasolina', N'Limited', 27, 14, 1, 2)
INSERT [dbo].[Automovil] ([IdAuto], [Anio], [KM], [Nserie], [Combustible], [Version], [IdModelo_fk], [IdColor_fk], [IdEstatusAuto_fk], [IdTransmision_fk]) VALUES (15, 2022, 25000, N'AUT000015', N'Eléctrico', N'Long Range', 29, 15, 1, 2)
INSERT [dbo].[Automovil] ([IdAuto], [Anio], [KM], [Nserie], [Combustible], [Version], [IdModelo_fk], [IdColor_fk], [IdEstatusAuto_fk], [IdTransmision_fk]) VALUES (16, 2020, 72000, N'AUT000016', N'Diésel', N'SR', 2, 1, 4, 1)
INSERT [dbo].[Automovil] ([IdAuto], [Anio], [KM], [Nserie], [Combustible], [Version], [IdModelo_fk], [IdColor_fk], [IdEstatusAuto_fk], [IdTransmision_fk]) VALUES (17, 2021, 51000, N'AUT000017', N'Gasolina', N'Advance', 4, 2, 5, 2)
INSERT [dbo].[Automovil] ([IdAuto], [Anio], [KM], [Nserie], [Combustible], [Version], [IdModelo_fk], [IdColor_fk], [IdEstatusAuto_fk], [IdTransmision_fk]) VALUES (18, 2022, 33000, N'AUT000018', N'Gasolina', N'Premier', 6, 3, 1, 2)
INSERT [dbo].[Automovil] ([IdAuto], [Anio], [KM], [Nserie], [Combustible], [Version], [IdModelo_fk], [IdColor_fk], [IdEstatusAuto_fk], [IdTransmision_fk]) VALUES (19, 2023, 19000, N'AUT000019', N'Gasolina', N'Highline', 8, 4, 1, 2)
INSERT [dbo].[Automovil] ([IdAuto], [Anio], [KM], [Nserie], [Combustible], [Version], [IdModelo_fk], [IdColor_fk], [IdEstatusAuto_fk], [IdTransmision_fk]) VALUES (20, 2021, 46000, N'AUT000020', N'Gasolina', N'XLT', 10, 5, 1, 1)
INSERT [dbo].[Automovil] ([IdAuto], [Anio], [KM], [Nserie], [Combustible], [Version], [IdModelo_fk], [IdColor_fk], [IdEstatusAuto_fk], [IdTransmision_fk]) VALUES (21, 2022, 28000, N'AUT000021', N'Gasolina', N'EX-L', 12, 6, 1, 2)
INSERT [dbo].[Automovil] ([IdAuto], [Anio], [KM], [Nserie], [Combustible], [Version], [IdModelo_fk], [IdColor_fk], [IdEstatusAuto_fk], [IdTransmision_fk]) VALUES (22, 2020, 61000, N'AUT000022', N'Gasolina', N'Grand Touring', 14, 7, 4, 2)
INSERT [dbo].[Automovil] ([IdAuto], [Anio], [KM], [Nserie], [Combustible], [Version], [IdModelo_fk], [IdColor_fk], [IdEstatusAuto_fk], [IdTransmision_fk]) VALUES (23, 2023, 15000, N'AUT000023', N'Gasolina', N'Limited', 16, 8, 1, 2)
INSERT [dbo].[Automovil] ([IdAuto], [Anio], [KM], [Nserie], [Combustible], [Version], [IdModelo_fk], [IdColor_fk], [IdEstatusAuto_fk], [IdTransmision_fk]) VALUES (24, 2022, 26000, N'AUT000024', N'Gasolina', N'GT-Line', 18, 9, 1, 2)
INSERT [dbo].[Automovil] ([IdAuto], [Anio], [KM], [Nserie], [Combustible], [Version], [IdModelo_fk], [IdColor_fk], [IdEstatusAuto_fk], [IdTransmision_fk]) VALUES (25, 2021, 37000, N'AUT000025', N'Gasolina', N'xDrive', 20, 10, 1, 2)
INSERT [dbo].[Automovil] ([IdAuto], [Anio], [KM], [Nserie], [Combustible], [Version], [IdModelo_fk], [IdColor_fk], [IdEstatusAuto_fk], [IdTransmision_fk]) VALUES (26, 2023, 14000, N'AUT000026', N'Híbrido', N'GLA 250e', 22, 11, 1, 2)
INSERT [dbo].[Automovil] ([IdAuto], [Anio], [KM], [Nserie], [Combustible], [Version], [IdModelo_fk], [IdColor_fk], [IdEstatusAuto_fk], [IdTransmision_fk]) VALUES (27, 2022, 30000, N'AUT000027', N'Gasolina', N'Premium', 24, 12, 1, 2)
INSERT [dbo].[Automovil] ([IdAuto], [Anio], [KM], [Nserie], [Combustible], [Version], [IdModelo_fk], [IdColor_fk], [IdEstatusAuto_fk], [IdTransmision_fk]) VALUES (28, 2020, 68000, N'AUT000028', N'Gasolina', N'GLX', 26, 13, 2, 1)
INSERT [dbo].[Automovil] ([IdAuto], [Anio], [KM], [Nserie], [Combustible], [Version], [IdModelo_fk], [IdColor_fk], [IdEstatusAuto_fk], [IdTransmision_fk]) VALUES (29, 2021, 49000, N'AUT000029', N'Gasolina', N'Rubicon', 28, 14, 1, 1)
INSERT [dbo].[Automovil] ([IdAuto], [Anio], [KM], [Nserie], [Combustible], [Version], [IdModelo_fk], [IdColor_fk], [IdEstatusAuto_fk], [IdTransmision_fk]) VALUES (30, 2023, 11000, N'AUT000030', N'Eléctrico', N'Standard', 29, 15, 1, 2)
GO
INSERT [dbo].[AutoPublicacion] ([IdAutoPublicacion], [IdAuto_fk], [IdPublicacion_fk]) VALUES (1, 1, 1)
INSERT [dbo].[AutoPublicacion] ([IdAutoPublicacion], [IdAuto_fk], [IdPublicacion_fk]) VALUES (2, 2, 2)
INSERT [dbo].[AutoPublicacion] ([IdAutoPublicacion], [IdAuto_fk], [IdPublicacion_fk]) VALUES (3, 3, 3)
INSERT [dbo].[AutoPublicacion] ([IdAutoPublicacion], [IdAuto_fk], [IdPublicacion_fk]) VALUES (4, 4, 4)
INSERT [dbo].[AutoPublicacion] ([IdAutoPublicacion], [IdAuto_fk], [IdPublicacion_fk]) VALUES (5, 5, 5)
INSERT [dbo].[AutoPublicacion] ([IdAutoPublicacion], [IdAuto_fk], [IdPublicacion_fk]) VALUES (6, 6, 6)
INSERT [dbo].[AutoPublicacion] ([IdAutoPublicacion], [IdAuto_fk], [IdPublicacion_fk]) VALUES (7, 7, 7)
INSERT [dbo].[AutoPublicacion] ([IdAutoPublicacion], [IdAuto_fk], [IdPublicacion_fk]) VALUES (8, 8, 8)
INSERT [dbo].[AutoPublicacion] ([IdAutoPublicacion], [IdAuto_fk], [IdPublicacion_fk]) VALUES (9, 9, 9)
INSERT [dbo].[AutoPublicacion] ([IdAutoPublicacion], [IdAuto_fk], [IdPublicacion_fk]) VALUES (10, 10, 10)
INSERT [dbo].[AutoPublicacion] ([IdAutoPublicacion], [IdAuto_fk], [IdPublicacion_fk]) VALUES (11, 11, 11)
INSERT [dbo].[AutoPublicacion] ([IdAutoPublicacion], [IdAuto_fk], [IdPublicacion_fk]) VALUES (12, 12, 12)
INSERT [dbo].[AutoPublicacion] ([IdAutoPublicacion], [IdAuto_fk], [IdPublicacion_fk]) VALUES (13, 13, 13)
INSERT [dbo].[AutoPublicacion] ([IdAutoPublicacion], [IdAuto_fk], [IdPublicacion_fk]) VALUES (14, 14, 14)
INSERT [dbo].[AutoPublicacion] ([IdAutoPublicacion], [IdAuto_fk], [IdPublicacion_fk]) VALUES (15, 15, 15)
INSERT [dbo].[AutoPublicacion] ([IdAutoPublicacion], [IdAuto_fk], [IdPublicacion_fk]) VALUES (16, 16, 16)
INSERT [dbo].[AutoPublicacion] ([IdAutoPublicacion], [IdAuto_fk], [IdPublicacion_fk]) VALUES (17, 17, 17)
INSERT [dbo].[AutoPublicacion] ([IdAutoPublicacion], [IdAuto_fk], [IdPublicacion_fk]) VALUES (18, 18, 18)
INSERT [dbo].[AutoPublicacion] ([IdAutoPublicacion], [IdAuto_fk], [IdPublicacion_fk]) VALUES (19, 19, 19)
INSERT [dbo].[AutoPublicacion] ([IdAutoPublicacion], [IdAuto_fk], [IdPublicacion_fk]) VALUES (20, 20, 20)
INSERT [dbo].[AutoPublicacion] ([IdAutoPublicacion], [IdAuto_fk], [IdPublicacion_fk]) VALUES (21, 21, 21)
INSERT [dbo].[AutoPublicacion] ([IdAutoPublicacion], [IdAuto_fk], [IdPublicacion_fk]) VALUES (22, 22, 22)
INSERT [dbo].[AutoPublicacion] ([IdAutoPublicacion], [IdAuto_fk], [IdPublicacion_fk]) VALUES (23, 23, 23)
INSERT [dbo].[AutoPublicacion] ([IdAutoPublicacion], [IdAuto_fk], [IdPublicacion_fk]) VALUES (24, 24, 24)
INSERT [dbo].[AutoPublicacion] ([IdAutoPublicacion], [IdAuto_fk], [IdPublicacion_fk]) VALUES (25, 25, 25)
INSERT [dbo].[AutoPublicacion] ([IdAutoPublicacion], [IdAuto_fk], [IdPublicacion_fk]) VALUES (26, 26, 26)
INSERT [dbo].[AutoPublicacion] ([IdAutoPublicacion], [IdAuto_fk], [IdPublicacion_fk]) VALUES (27, 27, 27)
INSERT [dbo].[AutoPublicacion] ([IdAutoPublicacion], [IdAuto_fk], [IdPublicacion_fk]) VALUES (28, 28, 28)
INSERT [dbo].[AutoPublicacion] ([IdAutoPublicacion], [IdAuto_fk], [IdPublicacion_fk]) VALUES (29, 29, 29)
INSERT [dbo].[AutoPublicacion] ([IdAutoPublicacion], [IdAuto_fk], [IdPublicacion_fk]) VALUES (30, 30, 30)
GO
INSERT [dbo].[Avaluo] ([IdAvaluo], [FechaAvaluo], [PrecioOfertado], [DictamenTecnico], [IdEmpleado_fk]) VALUES (1, N'2026-01-05', N'230000', N'Favorable', 1)
INSERT [dbo].[Avaluo] ([IdAvaluo], [FechaAvaluo], [PrecioOfertado], [DictamenTecnico], [IdEmpleado_fk]) VALUES (2, N'2026-01-08', N'175000', N'Favorable', 2)
INSERT [dbo].[Avaluo] ([IdAvaluo], [FechaAvaluo], [PrecioOfertado], [DictamenTecnico], [IdEmpleado_fk]) VALUES (3, N'2026-01-10', N'200000', N'Favorable', 3)
INSERT [dbo].[Avaluo] ([IdAvaluo], [FechaAvaluo], [PrecioOfertado], [DictamenTecnico], [IdEmpleado_fk]) VALUES (4, N'2026-01-12', N'260000', N'Con observaciones', 4)
INSERT [dbo].[Avaluo] ([IdAvaluo], [FechaAvaluo], [PrecioOfertado], [DictamenTecnico], [IdEmpleado_fk]) VALUES (5, N'2026-01-15', N'490000', N'Favorable', 5)
INSERT [dbo].[Avaluo] ([IdAvaluo], [FechaAvaluo], [PrecioOfertado], [DictamenTecnico], [IdEmpleado_fk]) VALUES (6, N'2026-01-18', N'295000', N'Favorable', 6)
INSERT [dbo].[Avaluo] ([IdAvaluo], [FechaAvaluo], [PrecioOfertado], [DictamenTecnico], [IdEmpleado_fk]) VALUES (7, N'2026-01-20', N'245000', N'Favorable', 7)
INSERT [dbo].[Avaluo] ([IdAvaluo], [FechaAvaluo], [PrecioOfertado], [DictamenTecnico], [IdEmpleado_fk]) VALUES (8, N'2026-01-22', N'275000', N'Con observaciones', 8)
INSERT [dbo].[Avaluo] ([IdAvaluo], [FechaAvaluo], [PrecioOfertado], [DictamenTecnico], [IdEmpleado_fk]) VALUES (9, N'2026-01-25', N'265000', N'No favorable', 9)
INSERT [dbo].[Avaluo] ([IdAvaluo], [FechaAvaluo], [PrecioOfertado], [DictamenTecnico], [IdEmpleado_fk]) VALUES (10, N'2026-01-28', N'420000', N'Favorable', 10)
INSERT [dbo].[Avaluo] ([IdAvaluo], [FechaAvaluo], [PrecioOfertado], [DictamenTecnico], [IdEmpleado_fk]) VALUES (11, N'2026-02-01', N'450000', N'Favorable', 11)
INSERT [dbo].[Avaluo] ([IdAvaluo], [FechaAvaluo], [PrecioOfertado], [DictamenTecnico], [IdEmpleado_fk]) VALUES (12, N'2026-02-03', N'400000', N'Favorable', 12)
INSERT [dbo].[Avaluo] ([IdAvaluo], [FechaAvaluo], [PrecioOfertado], [DictamenTecnico], [IdEmpleado_fk]) VALUES (13, N'2026-02-05', N'180000', N'Con observaciones', 13)
INSERT [dbo].[Avaluo] ([IdAvaluo], [FechaAvaluo], [PrecioOfertado], [DictamenTecnico], [IdEmpleado_fk]) VALUES (14, N'2026-02-08', N'370000', N'Favorable', 14)
INSERT [dbo].[Avaluo] ([IdAvaluo], [FechaAvaluo], [PrecioOfertado], [DictamenTecnico], [IdEmpleado_fk]) VALUES (15, N'2026-02-10', N'590000', N'Favorable', 15)
INSERT [dbo].[Avaluo] ([IdAvaluo], [FechaAvaluo], [PrecioOfertado], [DictamenTecnico], [IdEmpleado_fk]) VALUES (16, N'2026-02-12', N'300000', N'Con observaciones', 16)
INSERT [dbo].[Avaluo] ([IdAvaluo], [FechaAvaluo], [PrecioOfertado], [DictamenTecnico], [IdEmpleado_fk]) VALUES (17, N'2026-02-15', N'215000', N'Favorable', 17)
INSERT [dbo].[Avaluo] ([IdAvaluo], [FechaAvaluo], [PrecioOfertado], [DictamenTecnico], [IdEmpleado_fk]) VALUES (18, N'2026-02-18', N'225000', N'Favorable', 18)
INSERT [dbo].[Avaluo] ([IdAvaluo], [FechaAvaluo], [PrecioOfertado], [DictamenTecnico], [IdEmpleado_fk]) VALUES (19, N'2026-02-20', N'310000', N'Favorable', 19)
INSERT [dbo].[Avaluo] ([IdAvaluo], [FechaAvaluo], [PrecioOfertado], [DictamenTecnico], [IdEmpleado_fk]) VALUES (20, N'2026-02-22', N'550000', N'Con observaciones', 20)
INSERT [dbo].[Avaluo] ([IdAvaluo], [FechaAvaluo], [PrecioOfertado], [DictamenTecnico], [IdEmpleado_fk]) VALUES (21, N'2026-02-25', N'330000', N'Favorable', 21)
INSERT [dbo].[Avaluo] ([IdAvaluo], [FechaAvaluo], [PrecioOfertado], [DictamenTecnico], [IdEmpleado_fk]) VALUES (22, N'2026-03-01', N'295000', N'Con observaciones', 22)
INSERT [dbo].[Avaluo] ([IdAvaluo], [FechaAvaluo], [PrecioOfertado], [DictamenTecnico], [IdEmpleado_fk]) VALUES (23, N'2026-03-03', N'340000', N'Favorable', 23)
INSERT [dbo].[Avaluo] ([IdAvaluo], [FechaAvaluo], [PrecioOfertado], [DictamenTecnico], [IdEmpleado_fk]) VALUES (24, N'2026-03-05', N'290000', N'Favorable', 24)
INSERT [dbo].[Avaluo] ([IdAvaluo], [FechaAvaluo], [PrecioOfertado], [DictamenTecnico], [IdEmpleado_fk]) VALUES (25, N'2026-03-08', N'480000', N'Favorable', 25)
INSERT [dbo].[Avaluo] ([IdAvaluo], [FechaAvaluo], [PrecioOfertado], [DictamenTecnico], [IdEmpleado_fk]) VALUES (26, N'2026-03-10', N'580000', N'No favorable', 26)
INSERT [dbo].[Avaluo] ([IdAvaluo], [FechaAvaluo], [PrecioOfertado], [DictamenTecnico], [IdEmpleado_fk]) VALUES (27, N'2026-03-12', N'390000', N'Favorable', 27)
INSERT [dbo].[Avaluo] ([IdAvaluo], [FechaAvaluo], [PrecioOfertado], [DictamenTecnico], [IdEmpleado_fk]) VALUES (28, N'2026-03-15', N'190000', N'Con observaciones', 28)
INSERT [dbo].[Avaluo] ([IdAvaluo], [FechaAvaluo], [PrecioOfertado], [DictamenTecnico], [IdEmpleado_fk]) VALUES (29, N'2026-03-18', N'400000', N'Favorable', 29)
INSERT [dbo].[Avaluo] ([IdAvaluo], [FechaAvaluo], [PrecioOfertado], [DictamenTecnico], [IdEmpleado_fk]) VALUES (30, N'2026-03-20', N'620000', N'Favorable', 30)
GO
INSERT [dbo].[Ciudad] ([IdCiudad], [NombreCiudad], [IdEstado_fk]) VALUES (1, N'Guadalajara', 1)
INSERT [dbo].[Ciudad] ([IdCiudad], [NombreCiudad], [IdEstado_fk]) VALUES (2, N'Zapopan', 1)
INSERT [dbo].[Ciudad] ([IdCiudad], [NombreCiudad], [IdEstado_fk]) VALUES (3, N'Puerto Vallarta', 1)
INSERT [dbo].[Ciudad] ([IdCiudad], [NombreCiudad], [IdEstado_fk]) VALUES (4, N'Monterrey', 2)
INSERT [dbo].[Ciudad] ([IdCiudad], [NombreCiudad], [IdEstado_fk]) VALUES (5, N'San Nicolás de los Garza', 2)
INSERT [dbo].[Ciudad] ([IdCiudad], [NombreCiudad], [IdEstado_fk]) VALUES (6, N'Ciudad de México', 3)
INSERT [dbo].[Ciudad] ([IdCiudad], [NombreCiudad], [IdEstado_fk]) VALUES (7, N'Puebla de Zaragoza', 4)
INSERT [dbo].[Ciudad] ([IdCiudad], [NombreCiudad], [IdEstado_fk]) VALUES (8, N'León', 5)
INSERT [dbo].[Ciudad] ([IdCiudad], [NombreCiudad], [IdEstado_fk]) VALUES (9, N'Mérida', 6)
INSERT [dbo].[Ciudad] ([IdCiudad], [NombreCiudad], [IdEstado_fk]) VALUES (10, N'Santiago de Querétaro', 7)
INSERT [dbo].[Ciudad] ([IdCiudad], [NombreCiudad], [IdEstado_fk]) VALUES (11, N'Chihuahua', 8)
INSERT [dbo].[Ciudad] ([IdCiudad], [NombreCiudad], [IdEstado_fk]) VALUES (12, N'Hermosillo', 9)
INSERT [dbo].[Ciudad] ([IdCiudad], [NombreCiudad], [IdEstado_fk]) VALUES (13, N'Veracruz', 10)
INSERT [dbo].[Ciudad] ([IdCiudad], [NombreCiudad], [IdEstado_fk]) VALUES (14, N'Los Ángeles', 11)
INSERT [dbo].[Ciudad] ([IdCiudad], [NombreCiudad], [IdEstado_fk]) VALUES (15, N'San Diego', 11)
INSERT [dbo].[Ciudad] ([IdCiudad], [NombreCiudad], [IdEstado_fk]) VALUES (16, N'Houston', 12)
INSERT [dbo].[Ciudad] ([IdCiudad], [NombreCiudad], [IdEstado_fk]) VALUES (17, N'Dallas', 12)
INSERT [dbo].[Ciudad] ([IdCiudad], [NombreCiudad], [IdEstado_fk]) VALUES (18, N'Miami', 13)
INSERT [dbo].[Ciudad] ([IdCiudad], [NombreCiudad], [IdEstado_fk]) VALUES (19, N'Phoenix', 14)
INSERT [dbo].[Ciudad] ([IdCiudad], [NombreCiudad], [IdEstado_fk]) VALUES (20, N'Nueva York', 15)
INSERT [dbo].[Ciudad] ([IdCiudad], [NombreCiudad], [IdEstado_fk]) VALUES (21, N'Toronto', 16)
INSERT [dbo].[Ciudad] ([IdCiudad], [NombreCiudad], [IdEstado_fk]) VALUES (22, N'Ottawa', 16)
INSERT [dbo].[Ciudad] ([IdCiudad], [NombreCiudad], [IdEstado_fk]) VALUES (23, N'Montreal', 17)
INSERT [dbo].[Ciudad] ([IdCiudad], [NombreCiudad], [IdEstado_fk]) VALUES (24, N'Calgary', 18)
INSERT [dbo].[Ciudad] ([IdCiudad], [NombreCiudad], [IdEstado_fk]) VALUES (25, N'Múnich', 19)
INSERT [dbo].[Ciudad] ([IdCiudad], [NombreCiudad], [IdEstado_fk]) VALUES (26, N'Berlín', 20)
INSERT [dbo].[Ciudad] ([IdCiudad], [NombreCiudad], [IdEstado_fk]) VALUES (27, N'Tokio', 21)
INSERT [dbo].[Ciudad] ([IdCiudad], [NombreCiudad], [IdEstado_fk]) VALUES (28, N'Osaka', 22)
INSERT [dbo].[Ciudad] ([IdCiudad], [NombreCiudad], [IdEstado_fk]) VALUES (29, N'São Paulo', 23)
INSERT [dbo].[Ciudad] ([IdCiudad], [NombreCiudad], [IdEstado_fk]) VALUES (30, N'Madrid', 25)
GO
INSERT [dbo].[Cliente] ([IdCliente], [Nombre], [ApellidoPaterno], [ApellidoMaterno], [Telefono], [FechaRegistro]) VALUES (1, N'Pablo', N'Martinez', N'Loza', N'331145678', CAST(N'2010-06-19' AS Date))
INSERT [dbo].[Cliente] ([IdCliente], [Nombre], [ApellidoPaterno], [ApellidoMaterno], [Telefono], [FechaRegistro]) VALUES (2, N'Emiliano', N'Ocampo', N'Beltran', N'331587204', CAST(N'2024-03-12' AS Date))
INSERT [dbo].[Cliente] ([IdCliente], [Nombre], [ApellidoPaterno], [ApellidoMaterno], [Telefono], [FechaRegistro]) VALUES (3, N'Ximena', N'Cardenas', N'Ibarra', N'332614895', CAST(N'2024-04-25' AS Date))
INSERT [dbo].[Cliente] ([IdCliente], [Nombre], [ApellidoPaterno], [ApellidoMaterno], [Telefono], [FechaRegistro]) VALUES (4, N'Santiago', N'Villanueva', N'Ponce', N'333728461', CAST(N'2024-05-08' AS Date))
INSERT [dbo].[Cliente] ([IdCliente], [Nombre], [ApellidoPaterno], [ApellidoMaterno], [Telefono], [FechaRegistro]) VALUES (5, N'Regina', N'Esquivel', N'Montoya', N'334195827', CAST(N'2024-06-17' AS Date))
INSERT [dbo].[Cliente] ([IdCliente], [Nombre], [ApellidoPaterno], [ApellidoMaterno], [Telefono], [FechaRegistro]) VALUES (6, N'Gael', N'Figueroa', N'Zamora', N'335826194', CAST(N'2024-06-29' AS Date))
INSERT [dbo].[Cliente] ([IdCliente], [Nombre], [ApellidoPaterno], [ApellidoMaterno], [Telefono], [FechaRegistro]) VALUES (7, N'Abril', N'Valencia', N'Treviño', N'336417582', CAST(N'2024-07-04' AS Date))
INSERT [dbo].[Cliente] ([IdCliente], [Nombre], [ApellidoPaterno], [ApellidoMaterno], [Telefono], [FechaRegistro]) VALUES (8, N'Leonardo', N'Castañeda', N'Solis', N'337592846', CAST(N'2024-07-15' AS Date))
INSERT [dbo].[Cliente] ([IdCliente], [Nombre], [ApellidoPaterno], [ApellidoMaterno], [Telefono], [FechaRegistro]) VALUES (9, N'Miranda', N'Carrillo', N'Benitez', N'338164729', CAST(N'2024-07-22' AS Date))
INSERT [dbo].[Cliente] ([IdCliente], [Nombre], [ApellidoPaterno], [ApellidoMaterno], [Telefono], [FechaRegistro]) VALUES (10, N'Axel', N'Palacios', N'Ceballos', N'339275184', CAST(N'2024-08-03' AS Date))
INSERT [dbo].[Cliente] ([IdCliente], [Nombre], [ApellidoPaterno], [ApellidoMaterno], [Telefono], [FechaRegistro]) VALUES (11, N'Julieta', N'Arellano', N'Robles', N'331864257', CAST(N'2024-08-11' AS Date))
INSERT [dbo].[Cliente] ([IdCliente], [Nombre], [ApellidoPaterno], [ApellidoMaterno], [Telefono], [FechaRegistro]) VALUES (12, N'Iker', N'Bustamante', N'Galindo', N'332957641', CAST(N'2024-08-19' AS Date))
INSERT [dbo].[Cliente] ([IdCliente], [Nombre], [ApellidoPaterno], [ApellidoMaterno], [Telefono], [FechaRegistro]) VALUES (13, N'Zoe', N'Santillan', N'Peralta', N'333481926', CAST(N'2024-08-27' AS Date))
INSERT [dbo].[Cliente] ([IdCliente], [Nombre], [ApellidoPaterno], [ApellidoMaterno], [Telefono], [FechaRegistro]) VALUES (14, N'Matias', N'Escobar', N'Lozano', N'334762815', CAST(N'2024-09-06' AS Date))
INSERT [dbo].[Cliente] ([IdCliente], [Nombre], [ApellidoPaterno], [ApellidoMaterno], [Telefono], [FechaRegistro]) VALUES (15, N'Aitana', N'Valdez', N'Coronado', N'335194628', CAST(N'2024-09-14' AS Date))
INSERT [dbo].[Cliente] ([IdCliente], [Nombre], [ApellidoPaterno], [ApellidoMaterno], [Telefono], [FechaRegistro]) VALUES (16, N'Bruno', N'Meza', N'Arriaga', N'336825471', CAST(N'2024-09-23' AS Date))
INSERT [dbo].[Cliente] ([IdCliente], [Nombre], [ApellidoPaterno], [ApellidoMaterno], [Telefono], [FechaRegistro]) VALUES (17, N'Elisa', N'Quezada', N'Tovar', N'337416958', CAST(N'2024-10-02' AS Date))
INSERT [dbo].[Cliente] ([IdCliente], [Nombre], [ApellidoPaterno], [ApellidoMaterno], [Telefono], [FechaRegistro]) VALUES (18, N'Dario', N'Cedillo', N'Macias', N'338927164', CAST(N'2024-10-10' AS Date))
INSERT [dbo].[Cliente] ([IdCliente], [Nombre], [ApellidoPaterno], [ApellidoMaterno], [Telefono], [FechaRegistro]) VALUES (19, N'Natalia', N'Zepeda', N'Olvera', N'339518276', CAST(N'2024-10-18' AS Date))
INSERT [dbo].[Cliente] ([IdCliente], [Nombre], [ApellidoPaterno], [ApellidoMaterno], [Telefono], [FechaRegistro]) VALUES (20, N'Mauricio', N'Lemus', N'Villaseñor', N'331629485', CAST(N'2024-10-26' AS Date))
INSERT [dbo].[Cliente] ([IdCliente], [Nombre], [ApellidoPaterno], [ApellidoMaterno], [Telefono], [FechaRegistro]) VALUES (21, N'Alondra', N'Saucedo', N'Esparza', N'332784196', CAST(N'2024-11-05' AS Date))
INSERT [dbo].[Cliente] ([IdCliente], [Nombre], [ApellidoPaterno], [ApellidoMaterno], [Telefono], [FechaRegistro]) VALUES (22, N'Thiago', N'Murillo', N'Arteaga', N'333916572', CAST(N'2024-11-13' AS Date))
INSERT [dbo].[Cliente] ([IdCliente], [Nombre], [ApellidoPaterno], [ApellidoMaterno], [Telefono], [FechaRegistro]) VALUES (23, N'Fatima', N'Larios', N'Covarrubias', N'334528617', CAST(N'2024-11-21' AS Date))
INSERT [dbo].[Cliente] ([IdCliente], [Nombre], [ApellidoPaterno], [ApellidoMaterno], [Telefono], [FechaRegistro]) VALUES (24, N'Sebastian', N'Tapia', N'Escamilla', N'335671942', CAST(N'2024-11-29' AS Date))
INSERT [dbo].[Cliente] ([IdCliente], [Nombre], [ApellidoPaterno], [ApellidoMaterno], [Telefono], [FechaRegistro]) VALUES (25, N'Nicole', N'Becerra', N'Cantu', N'336285719', CAST(N'2024-12-07' AS Date))
INSERT [dbo].[Cliente] ([IdCliente], [Nombre], [ApellidoPaterno], [ApellidoMaterno], [Telefono], [FechaRegistro]) VALUES (26, N'Rodrigo', N'Amador', N'Trujillo', N'337849261', CAST(N'2024-12-15' AS Date))
INSERT [dbo].[Cliente] ([IdCliente], [Nombre], [ApellidoPaterno], [ApellidoMaterno], [Telefono], [FechaRegistro]) VALUES (27, N'Kiara', N'Saldana', N'Villalobos', N'338472615', CAST(N'2025-01-09' AS Date))
INSERT [dbo].[Cliente] ([IdCliente], [Nombre], [ApellidoPaterno], [ApellidoMaterno], [Telefono], [FechaRegistro]) VALUES (28, N'Adrian', N'Camacho', N'Renteria', N'339186427', CAST(N'2025-01-18' AS Date))
INSERT [dbo].[Cliente] ([IdCliente], [Nombre], [ApellidoPaterno], [ApellidoMaterno], [Telefono], [FechaRegistro]) VALUES (29, N'Samara', N'Lomeli', N'Barajas', N'331752864', CAST(N'2025-01-27' AS Date))
INSERT [dbo].[Cliente] ([IdCliente], [Nombre], [ApellidoPaterno], [ApellidoMaterno], [Telefono], [FechaRegistro]) VALUES (30, N'Nicolas', N'Dueñas', N'Robledo', N'332468153', CAST(N'2025-02-05' AS Date))
GO
INSERT [dbo].[Color] ([IdColor], [NombreColor]) VALUES (1, N'Blanco')
INSERT [dbo].[Color] ([IdColor], [NombreColor]) VALUES (2, N'Negro')
INSERT [dbo].[Color] ([IdColor], [NombreColor]) VALUES (3, N'Gris')
INSERT [dbo].[Color] ([IdColor], [NombreColor]) VALUES (4, N'Plata')
INSERT [dbo].[Color] ([IdColor], [NombreColor]) VALUES (5, N'Rojo')
INSERT [dbo].[Color] ([IdColor], [NombreColor]) VALUES (6, N'Azul')
INSERT [dbo].[Color] ([IdColor], [NombreColor]) VALUES (7, N'Azul marino')
INSERT [dbo].[Color] ([IdColor], [NombreColor]) VALUES (8, N'Blanco perlado')
INSERT [dbo].[Color] ([IdColor], [NombreColor]) VALUES (9, N'Negro metálico')
INSERT [dbo].[Color] ([IdColor], [NombreColor]) VALUES (10, N'Gris Oxford')
INSERT [dbo].[Color] ([IdColor], [NombreColor]) VALUES (11, N'Verde')
INSERT [dbo].[Color] ([IdColor], [NombreColor]) VALUES (12, N'Verde oscuro')
INSERT [dbo].[Color] ([IdColor], [NombreColor]) VALUES (13, N'Amarillo')
INSERT [dbo].[Color] ([IdColor], [NombreColor]) VALUES (14, N'Naranja')
INSERT [dbo].[Color] ([IdColor], [NombreColor]) VALUES (15, N'Café')
INSERT [dbo].[Color] ([IdColor], [NombreColor]) VALUES (16, N'Beige')
INSERT [dbo].[Color] ([IdColor], [NombreColor]) VALUES (17, N'Dorado')
INSERT [dbo].[Color] ([IdColor], [NombreColor]) VALUES (18, N'Vino')
INSERT [dbo].[Color] ([IdColor], [NombreColor]) VALUES (19, N'Marrón')
INSERT [dbo].[Color] ([IdColor], [NombreColor]) VALUES (20, N'Bronce')
INSERT [dbo].[Color] ([IdColor], [NombreColor]) VALUES (21, N'Gris titanio')
INSERT [dbo].[Color] ([IdColor], [NombreColor]) VALUES (22, N'Azul cielo')
INSERT [dbo].[Color] ([IdColor], [NombreColor]) VALUES (23, N'Rojo cereza')
INSERT [dbo].[Color] ([IdColor], [NombreColor]) VALUES (24, N'Plata metálico')
INSERT [dbo].[Color] ([IdColor], [NombreColor]) VALUES (25, N'Arena')
INSERT [dbo].[Color] ([IdColor], [NombreColor]) VALUES (26, N'Champagne')
INSERT [dbo].[Color] ([IdColor], [NombreColor]) VALUES (27, N'Morado')
INSERT [dbo].[Color] ([IdColor], [NombreColor]) VALUES (28, N'Turquesa')
INSERT [dbo].[Color] ([IdColor], [NombreColor]) VALUES (29, N'Azul eléctrico')
INSERT [dbo].[Color] ([IdColor], [NombreColor]) VALUES (30, N'Cobre')
GO
INSERT [dbo].[Empleado] ([IdEmpleado], [Nombre], [Apellido], [Nseguro]) VALUES (1, N'Juan', N'Perez', N'988')
INSERT [dbo].[Empleado] ([IdEmpleado], [Nombre], [Apellido], [Nseguro]) VALUES (2, N'Maria', N'Lopez', N'1025')
INSERT [dbo].[Empleado] ([IdEmpleado], [Nombre], [Apellido], [Nseguro]) VALUES (3, N'Carlos', N'Hernandez', N'1142')
INSERT [dbo].[Empleado] ([IdEmpleado], [Nombre], [Apellido], [Nseguro]) VALUES (4, N'Ana', N'Garcia', N'1203')
INSERT [dbo].[Empleado] ([IdEmpleado], [Nombre], [Apellido], [Nseguro]) VALUES (5, N'Luis', N'Martinez', N'1356')
INSERT [dbo].[Empleado] ([IdEmpleado], [Nombre], [Apellido], [Nseguro]) VALUES (6, N'Sofia', N'Ramirez', N'1487')
INSERT [dbo].[Empleado] ([IdEmpleado], [Nombre], [Apellido], [Nseguro]) VALUES (7, N'Pedro', N'Torres', N'1562')
INSERT [dbo].[Empleado] ([IdEmpleado], [Nombre], [Apellido], [Nseguro]) VALUES (8, N'Laura', N'Flores', N'1634')
INSERT [dbo].[Empleado] ([IdEmpleado], [Nombre], [Apellido], [Nseguro]) VALUES (9, N'Miguel', N'Sanchez', N'1749')
INSERT [dbo].[Empleado] ([IdEmpleado], [Nombre], [Apellido], [Nseguro]) VALUES (10, N'Daniela', N'Rivera', N'1821')
INSERT [dbo].[Empleado] ([IdEmpleado], [Nombre], [Apellido], [Nseguro]) VALUES (11, N'Jose', N'Gomez', N'1953')
INSERT [dbo].[Empleado] ([IdEmpleado], [Nombre], [Apellido], [Nseguro]) VALUES (12, N'Fernanda', N'Diaz', N'2046')
INSERT [dbo].[Empleado] ([IdEmpleado], [Nombre], [Apellido], [Nseguro]) VALUES (13, N'Diego', N'Cruz', N'2158')
INSERT [dbo].[Empleado] ([IdEmpleado], [Nombre], [Apellido], [Nseguro]) VALUES (14, N'Valeria', N'Morales', N'2237')
INSERT [dbo].[Empleado] ([IdEmpleado], [Nombre], [Apellido], [Nseguro]) VALUES (15, N'Alejandro', N'Reyes', N'2371')
INSERT [dbo].[Empleado] ([IdEmpleado], [Nombre], [Apellido], [Nseguro]) VALUES (16, N'Andrea', N'Ortiz', N'2465')
INSERT [dbo].[Empleado] ([IdEmpleado], [Nombre], [Apellido], [Nseguro]) VALUES (17, N'Ricardo', N'Gutierrez', N'2584')
INSERT [dbo].[Empleado] ([IdEmpleado], [Nombre], [Apellido], [Nseguro]) VALUES (18, N'Gabriela', N'Chavez', N'2691')
INSERT [dbo].[Empleado] ([IdEmpleado], [Nombre], [Apellido], [Nseguro]) VALUES (19, N'Eduardo', N'Mendoza', N'2738')
INSERT [dbo].[Empleado] ([IdEmpleado], [Nombre], [Apellido], [Nseguro]) VALUES (20, N'Mariana', N'Ruiz', N'2846')
INSERT [dbo].[Empleado] ([IdEmpleado], [Nombre], [Apellido], [Nseguro]) VALUES (21, N'Fernando', N'Alvarez', N'2962')
INSERT [dbo].[Empleado] ([IdEmpleado], [Nombre], [Apellido], [Nseguro]) VALUES (22, N'Camila', N'Jimenez', N'3075')
INSERT [dbo].[Empleado] ([IdEmpleado], [Nombre], [Apellido], [Nseguro]) VALUES (23, N'Roberto', N'Castillo', N'3184')
INSERT [dbo].[Empleado] ([IdEmpleado], [Nombre], [Apellido], [Nseguro]) VALUES (24, N'Natalia', N'Vargas', N'3297')
INSERT [dbo].[Empleado] ([IdEmpleado], [Nombre], [Apellido], [Nseguro]) VALUES (25, N'Francisco', N'Romero', N'3348')
INSERT [dbo].[Empleado] ([IdEmpleado], [Nombre], [Apellido], [Nseguro]) VALUES (26, N'Paola', N'Aguilar', N'3462')
INSERT [dbo].[Empleado] ([IdEmpleado], [Nombre], [Apellido], [Nseguro]) VALUES (27, N'Javier', N'Medina', N'3571')
INSERT [dbo].[Empleado] ([IdEmpleado], [Nombre], [Apellido], [Nseguro]) VALUES (28, N'Renata', N'Delgado', N'3685')
INSERT [dbo].[Empleado] ([IdEmpleado], [Nombre], [Apellido], [Nseguro]) VALUES (29, N'Manuel', N'Rojas', N'3794')
INSERT [dbo].[Empleado] ([IdEmpleado], [Nombre], [Apellido], [Nseguro]) VALUES (30, N'Isabel', N'Navarro', N'3862')
GO
INSERT [dbo].[Estado] ([IdEstado], [NombreEstado], [IdPais_fk]) VALUES (1, N'Jalisco', 1)
INSERT [dbo].[Estado] ([IdEstado], [NombreEstado], [IdPais_fk]) VALUES (2, N'Nuevo León', 1)
INSERT [dbo].[Estado] ([IdEstado], [NombreEstado], [IdPais_fk]) VALUES (3, N'Ciudad de México', 1)
INSERT [dbo].[Estado] ([IdEstado], [NombreEstado], [IdPais_fk]) VALUES (4, N'Puebla', 1)
INSERT [dbo].[Estado] ([IdEstado], [NombreEstado], [IdPais_fk]) VALUES (5, N'Guanajuato', 1)
INSERT [dbo].[Estado] ([IdEstado], [NombreEstado], [IdPais_fk]) VALUES (6, N'Yucatán', 1)
INSERT [dbo].[Estado] ([IdEstado], [NombreEstado], [IdPais_fk]) VALUES (7, N'Querétaro', 1)
INSERT [dbo].[Estado] ([IdEstado], [NombreEstado], [IdPais_fk]) VALUES (8, N'Chihuahua', 1)
INSERT [dbo].[Estado] ([IdEstado], [NombreEstado], [IdPais_fk]) VALUES (9, N'Sonora', 1)
INSERT [dbo].[Estado] ([IdEstado], [NombreEstado], [IdPais_fk]) VALUES (10, N'Veracruz', 1)
INSERT [dbo].[Estado] ([IdEstado], [NombreEstado], [IdPais_fk]) VALUES (11, N'California', 2)
INSERT [dbo].[Estado] ([IdEstado], [NombreEstado], [IdPais_fk]) VALUES (12, N'Texas', 2)
INSERT [dbo].[Estado] ([IdEstado], [NombreEstado], [IdPais_fk]) VALUES (13, N'Florida', 2)
INSERT [dbo].[Estado] ([IdEstado], [NombreEstado], [IdPais_fk]) VALUES (14, N'Arizona', 2)
INSERT [dbo].[Estado] ([IdEstado], [NombreEstado], [IdPais_fk]) VALUES (15, N'Nueva York', 2)
INSERT [dbo].[Estado] ([IdEstado], [NombreEstado], [IdPais_fk]) VALUES (16, N'Ontario', 3)
INSERT [dbo].[Estado] ([IdEstado], [NombreEstado], [IdPais_fk]) VALUES (17, N'Quebec', 3)
INSERT [dbo].[Estado] ([IdEstado], [NombreEstado], [IdPais_fk]) VALUES (18, N'Alberta', 3)
INSERT [dbo].[Estado] ([IdEstado], [NombreEstado], [IdPais_fk]) VALUES (19, N'Baviera', 4)
INSERT [dbo].[Estado] ([IdEstado], [NombreEstado], [IdPais_fk]) VALUES (20, N'Berlín', 4)
INSERT [dbo].[Estado] ([IdEstado], [NombreEstado], [IdPais_fk]) VALUES (21, N'Tokio', 5)
INSERT [dbo].[Estado] ([IdEstado], [NombreEstado], [IdPais_fk]) VALUES (22, N'Osaka', 5)
INSERT [dbo].[Estado] ([IdEstado], [NombreEstado], [IdPais_fk]) VALUES (23, N'São Paulo', 11)
INSERT [dbo].[Estado] ([IdEstado], [NombreEstado], [IdPais_fk]) VALUES (24, N'Río de Janeiro', 11)
INSERT [dbo].[Estado] ([IdEstado], [NombreEstado], [IdPais_fk]) VALUES (25, N'Madrid', 10)
INSERT [dbo].[Estado] ([IdEstado], [NombreEstado], [IdPais_fk]) VALUES (26, N'Cataluña', 10)
INSERT [dbo].[Estado] ([IdEstado], [NombreEstado], [IdPais_fk]) VALUES (27, N'Lombardía', 8)
INSERT [dbo].[Estado] ([IdEstado], [NombreEstado], [IdPais_fk]) VALUES (28, N'Toscana', 8)
INSERT [dbo].[Estado] ([IdEstado], [NombreEstado], [IdPais_fk]) VALUES (29, N'Antioquia', 13)
INSERT [dbo].[Estado] ([IdEstado], [NombreEstado], [IdPais_fk]) VALUES (30, N'Cundinamarca', 13)
GO
INSERT [dbo].[EstatusAuto] ([IdEstatusAuto], [DescripconEstatusAuto]) VALUES (1, N'Disponible')
INSERT [dbo].[EstatusAuto] ([IdEstatusAuto], [DescripconEstatusAuto]) VALUES (2, N'Vendido')
INSERT [dbo].[EstatusAuto] ([IdEstatusAuto], [DescripconEstatusAuto]) VALUES (3, N'Apartado')
INSERT [dbo].[EstatusAuto] ([IdEstatusAuto], [DescripconEstatusAuto]) VALUES (4, N'En reparación')
INSERT [dbo].[EstatusAuto] ([IdEstatusAuto], [DescripconEstatusAuto]) VALUES (5, N'En mantenimiento')
INSERT [dbo].[EstatusAuto] ([IdEstatusAuto], [DescripconEstatusAuto]) VALUES (6, N'En revisión mecánica')
INSERT [dbo].[EstatusAuto] ([IdEstatusAuto], [DescripconEstatusAuto]) VALUES (7, N'En espera de refacciones')
INSERT [dbo].[EstatusAuto] ([IdEstatusAuto], [DescripconEstatusAuto]) VALUES (8, N'En proceso de limpieza')
INSERT [dbo].[EstatusAuto] ([IdEstatusAuto], [DescripconEstatusAuto]) VALUES (9, N'En preparación para venta')
INSERT [dbo].[EstatusAuto] ([IdEstatusAuto], [DescripconEstatusAuto]) VALUES (10, N'Pendiente de documentación')
INSERT [dbo].[EstatusAuto] ([IdEstatusAuto], [DescripconEstatusAuto]) VALUES (11, N'Documentación completa')
INSERT [dbo].[EstatusAuto] ([IdEstatusAuto], [DescripconEstatusAuto]) VALUES (12, N'Pendiente de pago')
INSERT [dbo].[EstatusAuto] ([IdEstatusAuto], [DescripconEstatusAuto]) VALUES (13, N'Pago confirmado')
INSERT [dbo].[EstatusAuto] ([IdEstatusAuto], [DescripconEstatusAuto]) VALUES (14, N'En proceso de entrega')
INSERT [dbo].[EstatusAuto] ([IdEstatusAuto], [DescripconEstatusAuto]) VALUES (15, N'Entregado')
INSERT [dbo].[EstatusAuto] ([IdEstatusAuto], [DescripconEstatusAuto]) VALUES (16, N'Reservado')
INSERT [dbo].[EstatusAuto] ([IdEstatusAuto], [DescripconEstatusAuto]) VALUES (17, N'En exhibición')
INSERT [dbo].[EstatusAuto] ([IdEstatusAuto], [DescripconEstatusAuto]) VALUES (18, N'En traslado')
INSERT [dbo].[EstatusAuto] ([IdEstatusAuto], [DescripconEstatusAuto]) VALUES (19, N'Recibido en agencia')
INSERT [dbo].[EstatusAuto] ([IdEstatusAuto], [DescripconEstatusAuto]) VALUES (20, N'Pendiente de avalúo')
INSERT [dbo].[EstatusAuto] ([IdEstatusAuto], [DescripconEstatusAuto]) VALUES (21, N'Avalúo realizado')
INSERT [dbo].[EstatusAuto] ([IdEstatusAuto], [DescripconEstatusAuto]) VALUES (22, N'Rechazado por inspección')
INSERT [dbo].[EstatusAuto] ([IdEstatusAuto], [DescripconEstatusAuto]) VALUES (23, N'Baja del inventario')
INSERT [dbo].[EstatusAuto] ([IdEstatusAuto], [DescripconEstatusAuto]) VALUES (24, N'Recuperado para reventa')
INSERT [dbo].[EstatusAuto] ([IdEstatusAuto], [DescripconEstatusAuto]) VALUES (25, N'Con garantía vigente')
INSERT [dbo].[EstatusAuto] ([IdEstatusAuto], [DescripconEstatusAuto]) VALUES (26, N'Garantía vencida')
INSERT [dbo].[EstatusAuto] ([IdEstatusAuto], [DescripconEstatusAuto]) VALUES (27, N'Pendiente de reparación')
INSERT [dbo].[EstatusAuto] ([IdEstatusAuto], [DescripconEstatusAuto]) VALUES (28, N'Reparación finalizada')
INSERT [dbo].[EstatusAuto] ([IdEstatusAuto], [DescripconEstatusAuto]) VALUES (29, N'No disponible')
INSERT [dbo].[EstatusAuto] ([IdEstatusAuto], [DescripconEstatusAuto]) VALUES (30, N'En proceso de venta')
GO
INSERT [dbo].[EstatusAvaluo1] ([IdEstatusAvaluo], [DescripcionEstatusAva], [IdAvaluo_fk]) VALUES (1, N'Aprobado', 1)
INSERT [dbo].[EstatusAvaluo1] ([IdEstatusAvaluo], [DescripcionEstatusAva], [IdAvaluo_fk]) VALUES (2, N'Pendiente', 2)
INSERT [dbo].[EstatusAvaluo1] ([IdEstatusAvaluo], [DescripcionEstatusAva], [IdAvaluo_fk]) VALUES (3, N'Aprobado', 3)
INSERT [dbo].[EstatusAvaluo1] ([IdEstatusAvaluo], [DescripcionEstatusAva], [IdAvaluo_fk]) VALUES (4, N'En revisión', 4)
INSERT [dbo].[EstatusAvaluo1] ([IdEstatusAvaluo], [DescripcionEstatusAva], [IdAvaluo_fk]) VALUES (5, N'Aprobado', 5)
INSERT [dbo].[EstatusAvaluo1] ([IdEstatusAvaluo], [DescripcionEstatusAva], [IdAvaluo_fk]) VALUES (6, N'Completado', 6)
INSERT [dbo].[EstatusAvaluo1] ([IdEstatusAvaluo], [DescripcionEstatusAva], [IdAvaluo_fk]) VALUES (7, N'Aprobado', 7)
INSERT [dbo].[EstatusAvaluo1] ([IdEstatusAvaluo], [DescripcionEstatusAva], [IdAvaluo_fk]) VALUES (8, N'Pendiente', 8)
INSERT [dbo].[EstatusAvaluo1] ([IdEstatusAvaluo], [DescripcionEstatusAva], [IdAvaluo_fk]) VALUES (9, N'Rechazado', 9)
INSERT [dbo].[EstatusAvaluo1] ([IdEstatusAvaluo], [DescripcionEstatusAva], [IdAvaluo_fk]) VALUES (10, N'Aprobado', 10)
INSERT [dbo].[EstatusAvaluo1] ([IdEstatusAvaluo], [DescripcionEstatusAva], [IdAvaluo_fk]) VALUES (11, N'Completado', 11)
INSERT [dbo].[EstatusAvaluo1] ([IdEstatusAvaluo], [DescripcionEstatusAva], [IdAvaluo_fk]) VALUES (12, N'Aprobado', 12)
INSERT [dbo].[EstatusAvaluo1] ([IdEstatusAvaluo], [DescripcionEstatusAva], [IdAvaluo_fk]) VALUES (13, N'En revisión', 13)
INSERT [dbo].[EstatusAvaluo1] ([IdEstatusAvaluo], [DescripcionEstatusAva], [IdAvaluo_fk]) VALUES (14, N'Aprobado', 14)
INSERT [dbo].[EstatusAvaluo1] ([IdEstatusAvaluo], [DescripcionEstatusAva], [IdAvaluo_fk]) VALUES (15, N'Pendiente', 15)
INSERT [dbo].[EstatusAvaluo1] ([IdEstatusAvaluo], [DescripcionEstatusAva], [IdAvaluo_fk]) VALUES (16, N'Completado', 16)
INSERT [dbo].[EstatusAvaluo1] ([IdEstatusAvaluo], [DescripcionEstatusAva], [IdAvaluo_fk]) VALUES (17, N'Aprobado', 17)
INSERT [dbo].[EstatusAvaluo1] ([IdEstatusAvaluo], [DescripcionEstatusAva], [IdAvaluo_fk]) VALUES (18, N'Aprobado', 18)
INSERT [dbo].[EstatusAvaluo1] ([IdEstatusAvaluo], [DescripcionEstatusAva], [IdAvaluo_fk]) VALUES (19, N'En revisión', 19)
INSERT [dbo].[EstatusAvaluo1] ([IdEstatusAvaluo], [DescripcionEstatusAva], [IdAvaluo_fk]) VALUES (20, N'Aprobado', 20)
INSERT [dbo].[EstatusAvaluo1] ([IdEstatusAvaluo], [DescripcionEstatusAva], [IdAvaluo_fk]) VALUES (21, N'Completado', 21)
INSERT [dbo].[EstatusAvaluo1] ([IdEstatusAvaluo], [DescripcionEstatusAva], [IdAvaluo_fk]) VALUES (22, N'Pendiente', 22)
INSERT [dbo].[EstatusAvaluo1] ([IdEstatusAvaluo], [DescripcionEstatusAva], [IdAvaluo_fk]) VALUES (23, N'Aprobado', 23)
INSERT [dbo].[EstatusAvaluo1] ([IdEstatusAvaluo], [DescripcionEstatusAva], [IdAvaluo_fk]) VALUES (24, N'Aprobado', 24)
INSERT [dbo].[EstatusAvaluo1] ([IdEstatusAvaluo], [DescripcionEstatusAva], [IdAvaluo_fk]) VALUES (25, N'En revisión', 25)
INSERT [dbo].[EstatusAvaluo1] ([IdEstatusAvaluo], [DescripcionEstatusAva], [IdAvaluo_fk]) VALUES (26, N'Rechazado', 26)
INSERT [dbo].[EstatusAvaluo1] ([IdEstatusAvaluo], [DescripcionEstatusAva], [IdAvaluo_fk]) VALUES (27, N'Aprobado', 27)
INSERT [dbo].[EstatusAvaluo1] ([IdEstatusAvaluo], [DescripcionEstatusAva], [IdAvaluo_fk]) VALUES (28, N'Pendiente', 28)
INSERT [dbo].[EstatusAvaluo1] ([IdEstatusAvaluo], [DescripcionEstatusAva], [IdAvaluo_fk]) VALUES (29, N'Completado', 29)
INSERT [dbo].[EstatusAvaluo1] ([IdEstatusAvaluo], [DescripcionEstatusAva], [IdAvaluo_fk]) VALUES (30, N'Aprobado', 30)
GO
INSERT [dbo].[FotoAuto] ([IdFotoAuto], [UrlFoto], [Orden], [IdAuto_fk]) VALUES (1, N'https://ejemplo.com/autos/1/frontal.jpg', N'1', 1)
INSERT [dbo].[FotoAuto] ([IdFotoAuto], [UrlFoto], [Orden], [IdAuto_fk]) VALUES (2, N'https://ejemplo.com/autos/1/lateral.jpg', N'2', 1)
INSERT [dbo].[FotoAuto] ([IdFotoAuto], [UrlFoto], [Orden], [IdAuto_fk]) VALUES (3, N'https://ejemplo.com/autos/1/trasera.jpg', N'3', 1)
INSERT [dbo].[FotoAuto] ([IdFotoAuto], [UrlFoto], [Orden], [IdAuto_fk]) VALUES (4, N'https://ejemplo.com/autos/2/frontal.jpg', N'1', 2)
INSERT [dbo].[FotoAuto] ([IdFotoAuto], [UrlFoto], [Orden], [IdAuto_fk]) VALUES (5, N'https://ejemplo.com/autos/2/lateral.jpg', N'2', 2)
INSERT [dbo].[FotoAuto] ([IdFotoAuto], [UrlFoto], [Orden], [IdAuto_fk]) VALUES (6, N'https://ejemplo.com/autos/2/trasera.jpg', N'3', 2)
INSERT [dbo].[FotoAuto] ([IdFotoAuto], [UrlFoto], [Orden], [IdAuto_fk]) VALUES (7, N'https://ejemplo.com/autos/3/frontal.jpg', N'1', 3)
INSERT [dbo].[FotoAuto] ([IdFotoAuto], [UrlFoto], [Orden], [IdAuto_fk]) VALUES (8, N'https://ejemplo.com/autos/3/lateral.jpg', N'2', 3)
INSERT [dbo].[FotoAuto] ([IdFotoAuto], [UrlFoto], [Orden], [IdAuto_fk]) VALUES (9, N'https://ejemplo.com/autos/3/trasera.jpg', N'3', 3)
INSERT [dbo].[FotoAuto] ([IdFotoAuto], [UrlFoto], [Orden], [IdAuto_fk]) VALUES (10, N'https://ejemplo.com/autos/4/frontal.jpg', N'1', 4)
INSERT [dbo].[FotoAuto] ([IdFotoAuto], [UrlFoto], [Orden], [IdAuto_fk]) VALUES (11, N'https://ejemplo.com/autos/4/lateral.jpg', N'2', 4)
INSERT [dbo].[FotoAuto] ([IdFotoAuto], [UrlFoto], [Orden], [IdAuto_fk]) VALUES (12, N'https://ejemplo.com/autos/4/trasera.jpg', N'3', 4)
INSERT [dbo].[FotoAuto] ([IdFotoAuto], [UrlFoto], [Orden], [IdAuto_fk]) VALUES (13, N'https://ejemplo.com/autos/5/frontal.jpg', N'1', 5)
INSERT [dbo].[FotoAuto] ([IdFotoAuto], [UrlFoto], [Orden], [IdAuto_fk]) VALUES (14, N'https://ejemplo.com/autos/5/lateral.jpg', N'2', 5)
INSERT [dbo].[FotoAuto] ([IdFotoAuto], [UrlFoto], [Orden], [IdAuto_fk]) VALUES (15, N'https://ejemplo.com/autos/5/trasera.jpg', N'3', 5)
INSERT [dbo].[FotoAuto] ([IdFotoAuto], [UrlFoto], [Orden], [IdAuto_fk]) VALUES (16, N'https://ejemplo.com/autos/6/frontal.jpg', N'1', 6)
INSERT [dbo].[FotoAuto] ([IdFotoAuto], [UrlFoto], [Orden], [IdAuto_fk]) VALUES (17, N'https://ejemplo.com/autos/6/lateral.jpg', N'2', 6)
INSERT [dbo].[FotoAuto] ([IdFotoAuto], [UrlFoto], [Orden], [IdAuto_fk]) VALUES (18, N'https://ejemplo.com/autos/6/trasera.jpg', N'3', 6)
INSERT [dbo].[FotoAuto] ([IdFotoAuto], [UrlFoto], [Orden], [IdAuto_fk]) VALUES (19, N'https://ejemplo.com/autos/7/frontal.jpg', N'1', 7)
INSERT [dbo].[FotoAuto] ([IdFotoAuto], [UrlFoto], [Orden], [IdAuto_fk]) VALUES (20, N'https://ejemplo.com/autos/7/lateral.jpg', N'2', 7)
INSERT [dbo].[FotoAuto] ([IdFotoAuto], [UrlFoto], [Orden], [IdAuto_fk]) VALUES (21, N'https://ejemplo.com/autos/7/trasera.jpg', N'3', 7)
INSERT [dbo].[FotoAuto] ([IdFotoAuto], [UrlFoto], [Orden], [IdAuto_fk]) VALUES (22, N'https://ejemplo.com/autos/8/frontal.jpg', N'1', 8)
INSERT [dbo].[FotoAuto] ([IdFotoAuto], [UrlFoto], [Orden], [IdAuto_fk]) VALUES (23, N'https://ejemplo.com/autos/8/lateral.jpg', N'2', 8)
INSERT [dbo].[FotoAuto] ([IdFotoAuto], [UrlFoto], [Orden], [IdAuto_fk]) VALUES (24, N'https://ejemplo.com/autos/8/trasera.jpg', N'3', 8)
INSERT [dbo].[FotoAuto] ([IdFotoAuto], [UrlFoto], [Orden], [IdAuto_fk]) VALUES (25, N'https://ejemplo.com/autos/9/frontal.jpg', N'1', 9)
INSERT [dbo].[FotoAuto] ([IdFotoAuto], [UrlFoto], [Orden], [IdAuto_fk]) VALUES (26, N'https://ejemplo.com/autos/9/lateral.jpg', N'2', 9)
INSERT [dbo].[FotoAuto] ([IdFotoAuto], [UrlFoto], [Orden], [IdAuto_fk]) VALUES (27, N'https://ejemplo.com/autos/9/trasera.jpg', N'3', 9)
INSERT [dbo].[FotoAuto] ([IdFotoAuto], [UrlFoto], [Orden], [IdAuto_fk]) VALUES (28, N'https://ejemplo.com/autos/10/frontal.jpg', N'1', 10)
INSERT [dbo].[FotoAuto] ([IdFotoAuto], [UrlFoto], [Orden], [IdAuto_fk]) VALUES (29, N'https://ejemplo.com/autos/10/lateral.jpg', N'2', 10)
INSERT [dbo].[FotoAuto] ([IdFotoAuto], [UrlFoto], [Orden], [IdAuto_fk]) VALUES (30, N'https://ejemplo.com/autos/10/trasera.jpg', N'3', 10)
GO
INSERT [dbo].[Marca] ([IdMarca], [NombreMarca]) VALUES (1, N'Toyota')
INSERT [dbo].[Marca] ([IdMarca], [NombreMarca]) VALUES (2, N'Nissan')
INSERT [dbo].[Marca] ([IdMarca], [NombreMarca]) VALUES (3, N'Chevrolet')
INSERT [dbo].[Marca] ([IdMarca], [NombreMarca]) VALUES (4, N'Volkswagen')
INSERT [dbo].[Marca] ([IdMarca], [NombreMarca]) VALUES (5, N'Ford')
INSERT [dbo].[Marca] ([IdMarca], [NombreMarca]) VALUES (6, N'Honda')
INSERT [dbo].[Marca] ([IdMarca], [NombreMarca]) VALUES (7, N'Mazda')
INSERT [dbo].[Marca] ([IdMarca], [NombreMarca]) VALUES (8, N'Hyundai')
INSERT [dbo].[Marca] ([IdMarca], [NombreMarca]) VALUES (9, N'Kia')
INSERT [dbo].[Marca] ([IdMarca], [NombreMarca]) VALUES (10, N'BMW')
INSERT [dbo].[Marca] ([IdMarca], [NombreMarca]) VALUES (11, N'Mercedes-Benz')
INSERT [dbo].[Marca] ([IdMarca], [NombreMarca]) VALUES (12, N'Audi')
INSERT [dbo].[Marca] ([IdMarca], [NombreMarca]) VALUES (13, N'Renault')
INSERT [dbo].[Marca] ([IdMarca], [NombreMarca]) VALUES (14, N'Peugeot')
INSERT [dbo].[Marca] ([IdMarca], [NombreMarca]) VALUES (15, N'Suzuki')
INSERT [dbo].[Marca] ([IdMarca], [NombreMarca]) VALUES (16, N'Mitsubishi')
INSERT [dbo].[Marca] ([IdMarca], [NombreMarca]) VALUES (17, N'Subaru')
INSERT [dbo].[Marca] ([IdMarca], [NombreMarca]) VALUES (18, N'Tesla')
INSERT [dbo].[Marca] ([IdMarca], [NombreMarca]) VALUES (19, N'Volvo')
INSERT [dbo].[Marca] ([IdMarca], [NombreMarca]) VALUES (20, N'Jeep')
INSERT [dbo].[Marca] ([IdMarca], [NombreMarca]) VALUES (21, N'Dodge')
INSERT [dbo].[Marca] ([IdMarca], [NombreMarca]) VALUES (22, N'Chrysler')
INSERT [dbo].[Marca] ([IdMarca], [NombreMarca]) VALUES (23, N'Fiat')
INSERT [dbo].[Marca] ([IdMarca], [NombreMarca]) VALUES (24, N'Porsche')
INSERT [dbo].[Marca] ([IdMarca], [NombreMarca]) VALUES (25, N'Lexus')
INSERT [dbo].[Marca] ([IdMarca], [NombreMarca]) VALUES (26, N'Acura')
INSERT [dbo].[Marca] ([IdMarca], [NombreMarca]) VALUES (27, N'Infiniti')
INSERT [dbo].[Marca] ([IdMarca], [NombreMarca]) VALUES (28, N'Cadillac')
INSERT [dbo].[Marca] ([IdMarca], [NombreMarca]) VALUES (29, N'Land Rover')
INSERT [dbo].[Marca] ([IdMarca], [NombreMarca]) VALUES (30, N'BYD')
GO
INSERT [dbo].[Modelo] ([IdModelo], [NombreModelo], [IdMarca_fk]) VALUES (1, N'Corolla', 1)
INSERT [dbo].[Modelo] ([IdModelo], [NombreModelo], [IdMarca_fk]) VALUES (2, N'Hilux', 1)
INSERT [dbo].[Modelo] ([IdModelo], [NombreModelo], [IdMarca_fk]) VALUES (3, N'Versa', 2)
INSERT [dbo].[Modelo] ([IdModelo], [NombreModelo], [IdMarca_fk]) VALUES (4, N'Sentra', 2)
INSERT [dbo].[Modelo] ([IdModelo], [NombreModelo], [IdMarca_fk]) VALUES (5, N'Aveo', 3)
INSERT [dbo].[Modelo] ([IdModelo], [NombreModelo], [IdMarca_fk]) VALUES (6, N'Onix', 3)
INSERT [dbo].[Modelo] ([IdModelo], [NombreModelo], [IdMarca_fk]) VALUES (7, N'Jetta', 4)
INSERT [dbo].[Modelo] ([IdModelo], [NombreModelo], [IdMarca_fk]) VALUES (8, N'Golf', 4)
INSERT [dbo].[Modelo] ([IdModelo], [NombreModelo], [IdMarca_fk]) VALUES (9, N'Mustang', 5)
INSERT [dbo].[Modelo] ([IdModelo], [NombreModelo], [IdMarca_fk]) VALUES (10, N'F-150', 5)
INSERT [dbo].[Modelo] ([IdModelo], [NombreModelo], [IdMarca_fk]) VALUES (11, N'Civic', 6)
INSERT [dbo].[Modelo] ([IdModelo], [NombreModelo], [IdMarca_fk]) VALUES (12, N'CR-V', 6)
INSERT [dbo].[Modelo] ([IdModelo], [NombreModelo], [IdMarca_fk]) VALUES (13, N'Mazda3', 7)
INSERT [dbo].[Modelo] ([IdModelo], [NombreModelo], [IdMarca_fk]) VALUES (14, N'CX-5', 7)
INSERT [dbo].[Modelo] ([IdModelo], [NombreModelo], [IdMarca_fk]) VALUES (15, N'Elantra', 8)
INSERT [dbo].[Modelo] ([IdModelo], [NombreModelo], [IdMarca_fk]) VALUES (16, N'Tucson', 8)
INSERT [dbo].[Modelo] ([IdModelo], [NombreModelo], [IdMarca_fk]) VALUES (17, N'Forte', 9)
INSERT [dbo].[Modelo] ([IdModelo], [NombreModelo], [IdMarca_fk]) VALUES (18, N'Sportage', 9)
INSERT [dbo].[Modelo] ([IdModelo], [NombreModelo], [IdMarca_fk]) VALUES (19, N'Serie 3', 10)
INSERT [dbo].[Modelo] ([IdModelo], [NombreModelo], [IdMarca_fk]) VALUES (20, N'X5', 10)
INSERT [dbo].[Modelo] ([IdModelo], [NombreModelo], [IdMarca_fk]) VALUES (21, N'Clase C', 11)
INSERT [dbo].[Modelo] ([IdModelo], [NombreModelo], [IdMarca_fk]) VALUES (22, N'GLA', 11)
INSERT [dbo].[Modelo] ([IdModelo], [NombreModelo], [IdMarca_fk]) VALUES (23, N'A3', 12)
INSERT [dbo].[Modelo] ([IdModelo], [NombreModelo], [IdMarca_fk]) VALUES (24, N'Q5', 12)
INSERT [dbo].[Modelo] ([IdModelo], [NombreModelo], [IdMarca_fk]) VALUES (25, N'Swift', 15)
INSERT [dbo].[Modelo] ([IdModelo], [NombreModelo], [IdMarca_fk]) VALUES (26, N'Jimmy', 15)
INSERT [dbo].[Modelo] ([IdModelo], [NombreModelo], [IdMarca_fk]) VALUES (27, N'Wrangler', 20)
INSERT [dbo].[Modelo] ([IdModelo], [NombreModelo], [IdMarca_fk]) VALUES (28, N'Grand Cherokee', 20)
INSERT [dbo].[Modelo] ([IdModelo], [NombreModelo], [IdMarca_fk]) VALUES (29, N'Model 3', 18)
INSERT [dbo].[Modelo] ([IdModelo], [NombreModelo], [IdMarca_fk]) VALUES (30, N'Model Y', 18)
GO
INSERT [dbo].[OrdenPieza] ([IdOrdenPieza], [Cantidad], [IdPieza_fk], [IdOrdenReparacion_fk]) VALUES (1, 1, 1, 1)
INSERT [dbo].[OrdenPieza] ([IdOrdenPieza], [Cantidad], [IdPieza_fk], [IdOrdenReparacion_fk]) VALUES (2, 4, 2, 1)
INSERT [dbo].[OrdenPieza] ([IdOrdenPieza], [Cantidad], [IdPieza_fk], [IdOrdenReparacion_fk]) VALUES (3, 1, 3, 2)
INSERT [dbo].[OrdenPieza] ([IdOrdenPieza], [Cantidad], [IdPieza_fk], [IdOrdenReparacion_fk]) VALUES (4, 2, 4, 2)
INSERT [dbo].[OrdenPieza] ([IdOrdenPieza], [Cantidad], [IdPieza_fk], [IdOrdenReparacion_fk]) VALUES (5, 4, 5, 3)
INSERT [dbo].[OrdenPieza] ([IdOrdenPieza], [Cantidad], [IdPieza_fk], [IdOrdenReparacion_fk]) VALUES (6, 1, 6, 3)
INSERT [dbo].[OrdenPieza] ([IdOrdenPieza], [Cantidad], [IdPieza_fk], [IdOrdenReparacion_fk]) VALUES (7, 2, 7, 4)
INSERT [dbo].[OrdenPieza] ([IdOrdenPieza], [Cantidad], [IdPieza_fk], [IdOrdenReparacion_fk]) VALUES (8, 1, 8, 5)
INSERT [dbo].[OrdenPieza] ([IdOrdenPieza], [Cantidad], [IdPieza_fk], [IdOrdenReparacion_fk]) VALUES (9, 4, 9, 5)
INSERT [dbo].[OrdenPieza] ([IdOrdenPieza], [Cantidad], [IdPieza_fk], [IdOrdenReparacion_fk]) VALUES (10, 2, 10, 6)
INSERT [dbo].[OrdenPieza] ([IdOrdenPieza], [Cantidad], [IdPieza_fk], [IdOrdenReparacion_fk]) VALUES (11, 1, 11, 7)
INSERT [dbo].[OrdenPieza] ([IdOrdenPieza], [Cantidad], [IdPieza_fk], [IdOrdenReparacion_fk]) VALUES (12, 2, 12, 8)
INSERT [dbo].[OrdenPieza] ([IdOrdenPieza], [Cantidad], [IdPieza_fk], [IdOrdenReparacion_fk]) VALUES (13, 4, 13, 8)
INSERT [dbo].[OrdenPieza] ([IdOrdenPieza], [Cantidad], [IdPieza_fk], [IdOrdenReparacion_fk]) VALUES (14, 1, 14, 9)
INSERT [dbo].[OrdenPieza] ([IdOrdenPieza], [Cantidad], [IdPieza_fk], [IdOrdenReparacion_fk]) VALUES (15, 2, 15, 10)
INSERT [dbo].[OrdenPieza] ([IdOrdenPieza], [Cantidad], [IdPieza_fk], [IdOrdenReparacion_fk]) VALUES (16, 1, 16, 11)
INSERT [dbo].[OrdenPieza] ([IdOrdenPieza], [Cantidad], [IdPieza_fk], [IdOrdenReparacion_fk]) VALUES (17, 4, 17, 12)
INSERT [dbo].[OrdenPieza] ([IdOrdenPieza], [Cantidad], [IdPieza_fk], [IdOrdenReparacion_fk]) VALUES (18, 2, 18, 13)
INSERT [dbo].[OrdenPieza] ([IdOrdenPieza], [Cantidad], [IdPieza_fk], [IdOrdenReparacion_fk]) VALUES (19, 1, 19, 14)
INSERT [dbo].[OrdenPieza] ([IdOrdenPieza], [Cantidad], [IdPieza_fk], [IdOrdenReparacion_fk]) VALUES (20, 2, 20, 15)
INSERT [dbo].[OrdenPieza] ([IdOrdenPieza], [Cantidad], [IdPieza_fk], [IdOrdenReparacion_fk]) VALUES (21, 4, 21, 16)
INSERT [dbo].[OrdenPieza] ([IdOrdenPieza], [Cantidad], [IdPieza_fk], [IdOrdenReparacion_fk]) VALUES (22, 1, 22, 17)
INSERT [dbo].[OrdenPieza] ([IdOrdenPieza], [Cantidad], [IdPieza_fk], [IdOrdenReparacion_fk]) VALUES (23, 2, 23, 18)
INSERT [dbo].[OrdenPieza] ([IdOrdenPieza], [Cantidad], [IdPieza_fk], [IdOrdenReparacion_fk]) VALUES (24, 1, 24, 19)
INSERT [dbo].[OrdenPieza] ([IdOrdenPieza], [Cantidad], [IdPieza_fk], [IdOrdenReparacion_fk]) VALUES (25, 4, 25, 20)
INSERT [dbo].[OrdenPieza] ([IdOrdenPieza], [Cantidad], [IdPieza_fk], [IdOrdenReparacion_fk]) VALUES (26, 2, 26, 21)
INSERT [dbo].[OrdenPieza] ([IdOrdenPieza], [Cantidad], [IdPieza_fk], [IdOrdenReparacion_fk]) VALUES (27, 1, 27, 22)
INSERT [dbo].[OrdenPieza] ([IdOrdenPieza], [Cantidad], [IdPieza_fk], [IdOrdenReparacion_fk]) VALUES (28, 2, 28, 23)
INSERT [dbo].[OrdenPieza] ([IdOrdenPieza], [Cantidad], [IdPieza_fk], [IdOrdenReparacion_fk]) VALUES (29, 4, 29, 24)
INSERT [dbo].[OrdenPieza] ([IdOrdenPieza], [Cantidad], [IdPieza_fk], [IdOrdenReparacion_fk]) VALUES (30, 1, 30, 25)
GO
INSERT [dbo].[OrdenReparacion] ([IdOrdenReparacion], [Norden], [Fecha], [Total], [IdCliente_fk], [IdEmpleado_fk], [IdAuto_fk]) VALUES (1, 1001, CAST(N'2026-01-05' AS Date), 2500, 1, 1, 1)
INSERT [dbo].[OrdenReparacion] ([IdOrdenReparacion], [Norden], [Fecha], [Total], [IdCliente_fk], [IdEmpleado_fk], [IdAuto_fk]) VALUES (2, 1002, CAST(N'2026-01-08' AS Date), 1800, 2, 2, 2)
INSERT [dbo].[OrdenReparacion] ([IdOrdenReparacion], [Norden], [Fecha], [Total], [IdCliente_fk], [IdEmpleado_fk], [IdAuto_fk]) VALUES (3, 1003, CAST(N'2026-01-10' AS Date), 3200, 3, 3, 3)
INSERT [dbo].[OrdenReparacion] ([IdOrdenReparacion], [Norden], [Fecha], [Total], [IdCliente_fk], [IdEmpleado_fk], [IdAuto_fk]) VALUES (4, 1004, CAST(N'2026-01-12' AS Date), 950, 4, 4, 4)
INSERT [dbo].[OrdenReparacion] ([IdOrdenReparacion], [Norden], [Fecha], [Total], [IdCliente_fk], [IdEmpleado_fk], [IdAuto_fk]) VALUES (5, 1005, CAST(N'2026-01-15' AS Date), 4100, 5, 5, 5)
INSERT [dbo].[OrdenReparacion] ([IdOrdenReparacion], [Norden], [Fecha], [Total], [IdCliente_fk], [IdEmpleado_fk], [IdAuto_fk]) VALUES (6, 1006, CAST(N'2026-01-18' AS Date), 2200, 6, 6, 6)
INSERT [dbo].[OrdenReparacion] ([IdOrdenReparacion], [Norden], [Fecha], [Total], [IdCliente_fk], [IdEmpleado_fk], [IdAuto_fk]) VALUES (7, 1007, CAST(N'2026-01-20' AS Date), 1500, 7, 7, 7)
INSERT [dbo].[OrdenReparacion] ([IdOrdenReparacion], [Norden], [Fecha], [Total], [IdCliente_fk], [IdEmpleado_fk], [IdAuto_fk]) VALUES (8, 1008, CAST(N'2026-01-22' AS Date), 2800, 8, 8, 8)
INSERT [dbo].[OrdenReparacion] ([IdOrdenReparacion], [Norden], [Fecha], [Total], [IdCliente_fk], [IdEmpleado_fk], [IdAuto_fk]) VALUES (9, 1009, CAST(N'2026-01-25' AS Date), 3600, 9, 9, 9)
INSERT [dbo].[OrdenReparacion] ([IdOrdenReparacion], [Norden], [Fecha], [Total], [IdCliente_fk], [IdEmpleado_fk], [IdAuto_fk]) VALUES (10, 1010, CAST(N'2026-01-28' AS Date), 1200, 10, 10, 10)
INSERT [dbo].[OrdenReparacion] ([IdOrdenReparacion], [Norden], [Fecha], [Total], [IdCliente_fk], [IdEmpleado_fk], [IdAuto_fk]) VALUES (11, 1011, CAST(N'2026-02-01' AS Date), 2400, 11, 11, 11)
INSERT [dbo].[OrdenReparacion] ([IdOrdenReparacion], [Norden], [Fecha], [Total], [IdCliente_fk], [IdEmpleado_fk], [IdAuto_fk]) VALUES (12, 1012, CAST(N'2026-02-03' AS Date), 1750, 12, 12, 12)
INSERT [dbo].[OrdenReparacion] ([IdOrdenReparacion], [Norden], [Fecha], [Total], [IdCliente_fk], [IdEmpleado_fk], [IdAuto_fk]) VALUES (13, 1013, CAST(N'2026-02-05' AS Date), 5200, 13, 13, 13)
INSERT [dbo].[OrdenReparacion] ([IdOrdenReparacion], [Norden], [Fecha], [Total], [IdCliente_fk], [IdEmpleado_fk], [IdAuto_fk]) VALUES (14, 1014, CAST(N'2026-02-08' AS Date), 3100, 14, 14, 14)
INSERT [dbo].[OrdenReparacion] ([IdOrdenReparacion], [Norden], [Fecha], [Total], [IdCliente_fk], [IdEmpleado_fk], [IdAuto_fk]) VALUES (15, 1015, CAST(N'2026-02-10' AS Date), 4500, 15, 15, 15)
INSERT [dbo].[OrdenReparacion] ([IdOrdenReparacion], [Norden], [Fecha], [Total], [IdCliente_fk], [IdEmpleado_fk], [IdAuto_fk]) VALUES (16, 1016, CAST(N'2026-02-12' AS Date), 2000, 16, 16, 16)
INSERT [dbo].[OrdenReparacion] ([IdOrdenReparacion], [Norden], [Fecha], [Total], [IdCliente_fk], [IdEmpleado_fk], [IdAuto_fk]) VALUES (17, 1017, CAST(N'2026-02-15' AS Date), 1350, 17, 17, 17)
INSERT [dbo].[OrdenReparacion] ([IdOrdenReparacion], [Norden], [Fecha], [Total], [IdCliente_fk], [IdEmpleado_fk], [IdAuto_fk]) VALUES (18, 1018, CAST(N'2026-02-18' AS Date), 2900, 18, 18, 18)
INSERT [dbo].[OrdenReparacion] ([IdOrdenReparacion], [Norden], [Fecha], [Total], [IdCliente_fk], [IdEmpleado_fk], [IdAuto_fk]) VALUES (19, 1019, CAST(N'2026-02-20' AS Date), 3800, 19, 19, 19)
INSERT [dbo].[OrdenReparacion] ([IdOrdenReparacion], [Norden], [Fecha], [Total], [IdCliente_fk], [IdEmpleado_fk], [IdAuto_fk]) VALUES (20, 1020, CAST(N'2026-02-22' AS Date), 1600, 20, 20, 20)
INSERT [dbo].[OrdenReparacion] ([IdOrdenReparacion], [Norden], [Fecha], [Total], [IdCliente_fk], [IdEmpleado_fk], [IdAuto_fk]) VALUES (21, 1021, CAST(N'2026-02-25' AS Date), 2700, 21, 21, 21)
INSERT [dbo].[OrdenReparacion] ([IdOrdenReparacion], [Norden], [Fecha], [Total], [IdCliente_fk], [IdEmpleado_fk], [IdAuto_fk]) VALUES (22, 1022, CAST(N'2026-03-01' AS Date), 3400, 22, 22, 22)
INSERT [dbo].[OrdenReparacion] ([IdOrdenReparacion], [Norden], [Fecha], [Total], [IdCliente_fk], [IdEmpleado_fk], [IdAuto_fk]) VALUES (23, 1023, CAST(N'2026-03-03' AS Date), 1900, 23, 23, 23)
INSERT [dbo].[OrdenReparacion] ([IdOrdenReparacion], [Norden], [Fecha], [Total], [IdCliente_fk], [IdEmpleado_fk], [IdAuto_fk]) VALUES (24, 1024, CAST(N'2026-03-05' AS Date), 4200, 24, 24, 24)
INSERT [dbo].[OrdenReparacion] ([IdOrdenReparacion], [Norden], [Fecha], [Total], [IdCliente_fk], [IdEmpleado_fk], [IdAuto_fk]) VALUES (25, 1025, CAST(N'2026-03-08' AS Date), 2300, 25, 25, 25)
INSERT [dbo].[OrdenReparacion] ([IdOrdenReparacion], [Norden], [Fecha], [Total], [IdCliente_fk], [IdEmpleado_fk], [IdAuto_fk]) VALUES (26, 1026, CAST(N'2026-03-10' AS Date), 3100, 26, 26, 26)
INSERT [dbo].[OrdenReparacion] ([IdOrdenReparacion], [Norden], [Fecha], [Total], [IdCliente_fk], [IdEmpleado_fk], [IdAuto_fk]) VALUES (27, 1027, CAST(N'2026-03-12' AS Date), 1450, 27, 27, 27)
INSERT [dbo].[OrdenReparacion] ([IdOrdenReparacion], [Norden], [Fecha], [Total], [IdCliente_fk], [IdEmpleado_fk], [IdAuto_fk]) VALUES (28, 1028, CAST(N'2026-03-15' AS Date), 2600, 28, 28, 28)
INSERT [dbo].[OrdenReparacion] ([IdOrdenReparacion], [Norden], [Fecha], [Total], [IdCliente_fk], [IdEmpleado_fk], [IdAuto_fk]) VALUES (29, 1029, CAST(N'2026-03-18' AS Date), 3900, 29, 29, 29)
INSERT [dbo].[OrdenReparacion] ([IdOrdenReparacion], [Norden], [Fecha], [Total], [IdCliente_fk], [IdEmpleado_fk], [IdAuto_fk]) VALUES (30, 1030, CAST(N'2026-03-20' AS Date), 2150, 30, 30, 30)
GO
INSERT [dbo].[Pais] ([IdPais], [NombrePais]) VALUES (1, N'México')
INSERT [dbo].[Pais] ([IdPais], [NombrePais]) VALUES (2, N'Estados Unidos')
INSERT [dbo].[Pais] ([IdPais], [NombrePais]) VALUES (3, N'Canadá')
INSERT [dbo].[Pais] ([IdPais], [NombrePais]) VALUES (4, N'Alemania')
INSERT [dbo].[Pais] ([IdPais], [NombrePais]) VALUES (5, N'Japón')
INSERT [dbo].[Pais] ([IdPais], [NombrePais]) VALUES (6, N'Corea del Sur')
INSERT [dbo].[Pais] ([IdPais], [NombrePais]) VALUES (7, N'China')
INSERT [dbo].[Pais] ([IdPais], [NombrePais]) VALUES (8, N'Italia')
INSERT [dbo].[Pais] ([IdPais], [NombrePais]) VALUES (9, N'Francia')
INSERT [dbo].[Pais] ([IdPais], [NombrePais]) VALUES (10, N'España')
INSERT [dbo].[Pais] ([IdPais], [NombrePais]) VALUES (11, N'Brasil')
INSERT [dbo].[Pais] ([IdPais], [NombrePais]) VALUES (12, N'Argentina')
INSERT [dbo].[Pais] ([IdPais], [NombrePais]) VALUES (13, N'Colombia')
INSERT [dbo].[Pais] ([IdPais], [NombrePais]) VALUES (14, N'Chile')
INSERT [dbo].[Pais] ([IdPais], [NombrePais]) VALUES (15, N'Reino Unido')
INSERT [dbo].[Pais] ([IdPais], [NombrePais]) VALUES (16, N'Portugal')
INSERT [dbo].[Pais] ([IdPais], [NombrePais]) VALUES (17, N'Suecia')
INSERT [dbo].[Pais] ([IdPais], [NombrePais]) VALUES (18, N'India')
INSERT [dbo].[Pais] ([IdPais], [NombrePais]) VALUES (19, N'Tailandia')
INSERT [dbo].[Pais] ([IdPais], [NombrePais]) VALUES (20, N'Australia')
INSERT [dbo].[Pais] ([IdPais], [NombrePais]) VALUES (21, N'Suiza')
INSERT [dbo].[Pais] ([IdPais], [NombrePais]) VALUES (22, N'Bélgica')
INSERT [dbo].[Pais] ([IdPais], [NombrePais]) VALUES (23, N'Países Bajos')
INSERT [dbo].[Pais] ([IdPais], [NombrePais]) VALUES (24, N'Turquía')
INSERT [dbo].[Pais] ([IdPais], [NombrePais]) VALUES (25, N'República Checa')
INSERT [dbo].[Pais] ([IdPais], [NombrePais]) VALUES (26, N'Austria')
INSERT [dbo].[Pais] ([IdPais], [NombrePais]) VALUES (27, N'Polonia')
INSERT [dbo].[Pais] ([IdPais], [NombrePais]) VALUES (28, N'Rusia')
INSERT [dbo].[Pais] ([IdPais], [NombrePais]) VALUES (29, N'Indonesia')
INSERT [dbo].[Pais] ([IdPais], [NombrePais]) VALUES (30, N'Sudáfrica')
GO
INSERT [dbo].[Pieza] ([IdPieza], [Nombre], [Unidad], [Medida]) VALUES (1, N'Filtro de aceite', N'pieza', 10)
INSERT [dbo].[Pieza] ([IdPieza], [Nombre], [Unidad], [Medida]) VALUES (2, N'Filtro de aire', N'pieza', 25)
INSERT [dbo].[Pieza] ([IdPieza], [Nombre], [Unidad], [Medida]) VALUES (3, N'Bujía', N'pieza', 14)
INSERT [dbo].[Pieza] ([IdPieza], [Nombre], [Unidad], [Medida]) VALUES (4, N'Balata delantera', N'juego', 15)
INSERT [dbo].[Pieza] ([IdPieza], [Nombre], [Unidad], [Medida]) VALUES (5, N'Disco de freno', N'pieza', 28)
INSERT [dbo].[Pieza] ([IdPieza], [Nombre], [Unidad], [Medida]) VALUES (6, N'Banda de distribución', N'pieza', 120)
INSERT [dbo].[Pieza] ([IdPieza], [Nombre], [Unidad], [Medida]) VALUES (7, N'Bomba de agua', N'pieza', 12)
INSERT [dbo].[Pieza] ([IdPieza], [Nombre], [Unidad], [Medida]) VALUES (8, N'Radiador', N'pieza', 60)
INSERT [dbo].[Pieza] ([IdPieza], [Nombre], [Unidad], [Medida]) VALUES (9, N'Alternador', N'pieza', 15)
INSERT [dbo].[Pieza] ([IdPieza], [Nombre], [Unidad], [Medida]) VALUES (10, N'Batería automotriz', N'pieza', 12)
INSERT [dbo].[Pieza] ([IdPieza], [Nombre], [Unidad], [Medida]) VALUES (11, N'Amortiguador delantero', N'pieza', 55)
INSERT [dbo].[Pieza] ([IdPieza], [Nombre], [Unidad], [Medida]) VALUES (12, N'Amortiguador trasero', N'pieza', 50)
INSERT [dbo].[Pieza] ([IdPieza], [Nombre], [Unidad], [Medida]) VALUES (13, N'Terminal de dirección', N'pieza', 12)
INSERT [dbo].[Pieza] ([IdPieza], [Nombre], [Unidad], [Medida]) VALUES (14, N'Rótula de suspensión', N'pieza', 10)
INSERT [dbo].[Pieza] ([IdPieza], [Nombre], [Unidad], [Medida]) VALUES (15, N'Bomba de gasolina', N'pieza', 12)
INSERT [dbo].[Pieza] ([IdPieza], [Nombre], [Unidad], [Medida]) VALUES (16, N'Inyector de combustible', N'pieza', 8)
INSERT [dbo].[Pieza] ([IdPieza], [Nombre], [Unidad], [Medida]) VALUES (17, N'Manguera de radiador', N'pieza', 35)
INSERT [dbo].[Pieza] ([IdPieza], [Nombre], [Unidad], [Medida]) VALUES (18, N'Termostato', N'pieza', 5)
INSERT [dbo].[Pieza] ([IdPieza], [Nombre], [Unidad], [Medida]) VALUES (19, N'Embrague', N'juego', 22)
INSERT [dbo].[Pieza] ([IdPieza], [Nombre], [Unidad], [Medida]) VALUES (20, N'Junta de culata', N'pieza', 40)
INSERT [dbo].[Pieza] ([IdPieza], [Nombre], [Unidad], [Medida]) VALUES (21, N'Sensor de oxígeno', N'pieza', 8)
INSERT [dbo].[Pieza] ([IdPieza], [Nombre], [Unidad], [Medida]) VALUES (22, N'Motor de arranque', N'pieza', 18)
INSERT [dbo].[Pieza] ([IdPieza], [Nombre], [Unidad], [Medida]) VALUES (23, N'Limpiaparabrisas', N'par', 60)
INSERT [dbo].[Pieza] ([IdPieza], [Nombre], [Unidad], [Medida]) VALUES (24, N'Faro delantero', N'pieza', 30)
INSERT [dbo].[Pieza] ([IdPieza], [Nombre], [Unidad], [Medida]) VALUES (25, N'Espejo lateral', N'pieza', 20)
INSERT [dbo].[Pieza] ([IdPieza], [Nombre], [Unidad], [Medida]) VALUES (26, N'Llanta', N'pieza', 16)
INSERT [dbo].[Pieza] ([IdPieza], [Nombre], [Unidad], [Medida]) VALUES (27, N'Rin', N'pieza', 16)
INSERT [dbo].[Pieza] ([IdPieza], [Nombre], [Unidad], [Medida]) VALUES (28, N'Fusible automotriz', N'pieza', 2)
INSERT [dbo].[Pieza] ([IdPieza], [Nombre], [Unidad], [Medida]) VALUES (29, N'Correa de accesorios', N'pieza', 90)
INSERT [dbo].[Pieza] ([IdPieza], [Nombre], [Unidad], [Medida]) VALUES (30, N'Filtro de combustible', N'pieza', 12)
GO
INSERT [dbo].[Publicacion] ([IdPublicacion], [FechaInicio], [PrecioPublicado], [Estatus], [FechaFin], [Titulo], [Descripcion]) VALUES (1, CAST(N'2026-01-05' AS Date), 245000, N'Finalizada', CAST(N'2026-02-05' AS Date), N'Corolla 2022', N'Sedán en buen estado')
INSERT [dbo].[Publicacion] ([IdPublicacion], [FechaInicio], [PrecioPublicado], [Estatus], [FechaFin], [Titulo], [Descripcion]) VALUES (2, CAST(N'2026-01-08' AS Date), 185000, N'Finalizada', CAST(N'2026-02-08' AS Date), N'Versa 2021', N'Económico y rendidor')
INSERT [dbo].[Publicacion] ([IdPublicacion], [FechaInicio], [PrecioPublicado], [Estatus], [FechaFin], [Titulo], [Descripcion]) VALUES (3, CAST(N'2026-01-10' AS Date), 210000, N'Finalizada', CAST(N'2026-02-15' AS Date), N'Aveo 2023', N'Poco kilometraje')
INSERT [dbo].[Publicacion] ([IdPublicacion], [FechaInicio], [PrecioPublicado], [Estatus], [FechaFin], [Titulo], [Descripcion]) VALUES (4, CAST(N'2026-01-12' AS Date), 275000, N'Finalizada', CAST(N'2026-02-20' AS Date), N'Jetta 2020', N'Buen estado general')
INSERT [dbo].[Publicacion] ([IdPublicacion], [FechaInicio], [PrecioPublicado], [Estatus], [FechaFin], [Titulo], [Descripcion]) VALUES (5, CAST(N'2026-01-15' AS Date), 520000, N'Finalizada', CAST(N'2026-03-01' AS Date), N'Mustang 2022', N'Deportivo bien cuidado')
INSERT [dbo].[Publicacion] ([IdPublicacion], [FechaInicio], [PrecioPublicado], [Estatus], [FechaFin], [Titulo], [Descripcion]) VALUES (6, CAST(N'2026-01-18' AS Date), 310000, N'Finalizada', CAST(N'2026-03-02' AS Date), N'Civic 2021', N'Interior en buen estado')
INSERT [dbo].[Publicacion] ([IdPublicacion], [FechaInicio], [PrecioPublicado], [Estatus], [FechaFin], [Titulo], [Descripcion]) VALUES (7, CAST(N'2026-01-20' AS Date), 260000, N'Finalizada', CAST(N'2026-02-20' AS Date), N'Mazda3 2023', N'Poco uso')
INSERT [dbo].[Publicacion] ([IdPublicacion], [FechaInicio], [PrecioPublicado], [Estatus], [FechaFin], [Titulo], [Descripcion]) VALUES (8, CAST(N'2026-01-22' AS Date), 290000, N'Finalizada', CAST(N'2026-03-05' AS Date), N'Elantra 2022', N'Sedán cómodo')
INSERT [dbo].[Publicacion] ([IdPublicacion], [FechaInicio], [PrecioPublicado], [Estatus], [FechaFin], [Titulo], [Descripcion]) VALUES (9, CAST(N'2026-01-25' AS Date), 280000, N'Finalizada', CAST(N'2026-03-10' AS Date), N'Forte 2021', N'Buen rendimiento')
INSERT [dbo].[Publicacion] ([IdPublicacion], [FechaInicio], [PrecioPublicado], [Estatus], [FechaFin], [Titulo], [Descripcion]) VALUES (10, CAST(N'2026-01-28' AS Date), 450000, N'Finalizada', CAST(N'2026-03-15' AS Date), N'Serie 3 2020', N'Lujo y comodidad')
INSERT [dbo].[Publicacion] ([IdPublicacion], [FechaInicio], [PrecioPublicado], [Estatus], [FechaFin], [Titulo], [Descripcion]) VALUES (11, CAST(N'2026-02-01' AS Date), 480000, N'Finalizada', CAST(N'2026-03-20' AS Date), N'Clase C 2023', N'Excelente conservación')
INSERT [dbo].[Publicacion] ([IdPublicacion], [FechaInicio], [PrecioPublicado], [Estatus], [FechaFin], [Titulo], [Descripcion]) VALUES (12, CAST(N'2026-02-03' AS Date), 430000, N'Finalizada', CAST(N'2026-03-22' AS Date), N'A3 2022', N'Diseño elegante')
INSERT [dbo].[Publicacion] ([IdPublicacion], [FechaInicio], [PrecioPublicado], [Estatus], [FechaFin], [Titulo], [Descripcion]) VALUES (13, CAST(N'2026-02-05' AS Date), 195000, N'Finalizada', CAST(N'2026-03-01' AS Date), N'Swift 2021', N'Compacto y económico')
INSERT [dbo].[Publicacion] ([IdPublicacion], [FechaInicio], [PrecioPublicado], [Estatus], [FechaFin], [Titulo], [Descripcion]) VALUES (14, CAST(N'2026-02-08' AS Date), 390000, N'Finalizada', CAST(N'2026-03-25' AS Date), N'Wrangler 2023', N'Listo para aventura')
INSERT [dbo].[Publicacion] ([IdPublicacion], [FechaInicio], [PrecioPublicado], [Estatus], [FechaFin], [Titulo], [Descripcion]) VALUES (15, CAST(N'2026-02-10' AS Date), 620000, N'Finalizada', CAST(N'2026-04-01' AS Date), N'Model 3 2022', N'Auto eléctrico')
INSERT [dbo].[Publicacion] ([IdPublicacion], [FechaInicio], [PrecioPublicado], [Estatus], [FechaFin], [Titulo], [Descripcion]) VALUES (16, CAST(N'2026-02-12' AS Date), 320000, N'Finalizada', CAST(N'2026-03-30' AS Date), N'Hilux 2020', N'Pickup de trabajo')
INSERT [dbo].[Publicacion] ([IdPublicacion], [FechaInicio], [PrecioPublicado], [Estatus], [FechaFin], [Titulo], [Descripcion]) VALUES (17, CAST(N'2026-02-15' AS Date), 230000, N'Finalizada', CAST(N'2026-03-18' AS Date), N'Sentra 2021', N'Sedán familiar')
INSERT [dbo].[Publicacion] ([IdPublicacion], [FechaInicio], [PrecioPublicado], [Estatus], [FechaFin], [Titulo], [Descripcion]) VALUES (18, CAST(N'2026-02-18' AS Date), 240000, N'Finalizada', CAST(N'2026-03-25' AS Date), N'Onix 2022', N'Compacto y práctico')
INSERT [dbo].[Publicacion] ([IdPublicacion], [FechaInicio], [PrecioPublicado], [Estatus], [FechaFin], [Titulo], [Descripcion]) VALUES (19, CAST(N'2026-02-20' AS Date), 330000, N'Finalizada', CAST(N'2026-04-05' AS Date), N'Golf 2023', N'Diseño deportivo')
INSERT [dbo].[Publicacion] ([IdPublicacion], [FechaInicio], [PrecioPublicado], [Estatus], [FechaFin], [Titulo], [Descripcion]) VALUES (20, CAST(N'2026-02-22' AS Date), 590000, N'Finalizada', CAST(N'2026-04-10' AS Date), N'F-150 2021', N'Pickup amplia')
INSERT [dbo].[Publicacion] ([IdPublicacion], [FechaInicio], [PrecioPublicado], [Estatus], [FechaFin], [Titulo], [Descripcion]) VALUES (21, CAST(N'2026-02-25' AS Date), 350000, N'Finalizada', CAST(N'2026-04-15' AS Date), N'CR-V 2022', N'SUV familiar')
INSERT [dbo].[Publicacion] ([IdPublicacion], [FechaInicio], [PrecioPublicado], [Estatus], [FechaFin], [Titulo], [Descripcion]) VALUES (22, CAST(N'2026-03-01' AS Date), 315000, N'Finalizada', CAST(N'2026-04-10' AS Date), N'CX-5 2020', N'SUV cómoda')
INSERT [dbo].[Publicacion] ([IdPublicacion], [FechaInicio], [PrecioPublicado], [Estatus], [FechaFin], [Titulo], [Descripcion]) VALUES (23, CAST(N'2026-03-03' AS Date), 360000, N'Finalizada', CAST(N'2026-04-20' AS Date), N'Tucson 2023', N'SUV moderna')
INSERT [dbo].[Publicacion] ([IdPublicacion], [FechaInicio], [PrecioPublicado], [Estatus], [FechaFin], [Titulo], [Descripcion]) VALUES (24, CAST(N'2026-03-05' AS Date), 305000, N'Finalizada', CAST(N'2026-04-25' AS Date), N'Sportage 2022', N'Amplia y cómoda')
INSERT [dbo].[Publicacion] ([IdPublicacion], [FechaInicio], [PrecioPublicado], [Estatus], [FechaFin], [Titulo], [Descripcion]) VALUES (25, CAST(N'2026-03-08' AS Date), 510000, N'Finalizada', CAST(N'2026-04-30' AS Date), N'X5 2021', N'SUV de lujo')
INSERT [dbo].[Publicacion] ([IdPublicacion], [FechaInicio], [PrecioPublicado], [Estatus], [FechaFin], [Titulo], [Descripcion]) VALUES (26, CAST(N'2026-03-10' AS Date), 620000, N'Finalizada', CAST(N'2026-05-05' AS Date), N'GLA 2023', N'SUV híbrida')
INSERT [dbo].[Publicacion] ([IdPublicacion], [FechaInicio], [PrecioPublicado], [Estatus], [FechaFin], [Titulo], [Descripcion]) VALUES (27, CAST(N'2026-03-12' AS Date), 410000, N'Finalizada', CAST(N'2026-05-10' AS Date), N'Q5 2022', N'SUV elegante')
INSERT [dbo].[Publicacion] ([IdPublicacion], [FechaInicio], [PrecioPublicado], [Estatus], [FechaFin], [Titulo], [Descripcion]) VALUES (28, CAST(N'2026-03-15' AS Date), 205000, N'Finalizada', CAST(N'2026-04-15' AS Date), N'Vitara 2020', N'Compacta y versátil')
INSERT [dbo].[Publicacion] ([IdPublicacion], [FechaInicio], [PrecioPublicado], [Estatus], [FechaFin], [Titulo], [Descripcion]) VALUES (29, CAST(N'2026-03-18' AS Date), 420000, N'Finalizada', CAST(N'2026-05-15' AS Date), N'Grand Cherokee 2021', N'SUV potente')
INSERT [dbo].[Publicacion] ([IdPublicacion], [FechaInicio], [PrecioPublicado], [Estatus], [FechaFin], [Titulo], [Descripcion]) VALUES (30, CAST(N'2026-03-20' AS Date), 650000, N'Finalizada', CAST(N'2026-05-20' AS Date), N'Model Y 2023', N'SUV eléctrica')
GO
INSERT [dbo].[RevisionAvaluo] ([IdRevisionAvaluo], [Categoria], [Calificacion], [Observacion], [IdAvaluo_fk]) VALUES (1, N'Motor', 9, N'Sin fallas', 1)
INSERT [dbo].[RevisionAvaluo] ([IdRevisionAvaluo], [Categoria], [Calificacion], [Observacion], [IdAvaluo_fk]) VALUES (2, N'Carroceria', 8, N'Rayones leves', 2)
INSERT [dbo].[RevisionAvaluo] ([IdRevisionAvaluo], [Categoria], [Calificacion], [Observacion], [IdAvaluo_fk]) VALUES (3, N'Transmision', 9, N'Funciona bien', 3)
INSERT [dbo].[RevisionAvaluo] ([IdRevisionAvaluo], [Categoria], [Calificacion], [Observacion], [IdAvaluo_fk]) VALUES (4, N'Frenos', 7, N'Desgaste moderado', 4)
INSERT [dbo].[RevisionAvaluo] ([IdRevisionAvaluo], [Categoria], [Calificacion], [Observacion], [IdAvaluo_fk]) VALUES (5, N'Interior', 8, N'Buen estado', 5)
INSERT [dbo].[RevisionAvaluo] ([IdRevisionAvaluo], [Categoria], [Calificacion], [Observacion], [IdAvaluo_fk]) VALUES (6, N'Llantas', 6, N'Desgaste visible', 6)
INSERT [dbo].[RevisionAvaluo] ([IdRevisionAvaluo], [Categoria], [Calificacion], [Observacion], [IdAvaluo_fk]) VALUES (7, N'Suspension', 8, N'Sin ruidos', 7)
INSERT [dbo].[RevisionAvaluo] ([IdRevisionAvaluo], [Categoria], [Calificacion], [Observacion], [IdAvaluo_fk]) VALUES (8, N'Sistema electrico', 9, N'Funciona bien', 8)
INSERT [dbo].[RevisionAvaluo] ([IdRevisionAvaluo], [Categoria], [Calificacion], [Observacion], [IdAvaluo_fk]) VALUES (9, N'Motor', 7, N'Fuga menor', 9)
INSERT [dbo].[RevisionAvaluo] ([IdRevisionAvaluo], [Categoria], [Calificacion], [Observacion], [IdAvaluo_fk]) VALUES (10, N'Carroceria', 9, N'Sin daños graves', 10)
INSERT [dbo].[RevisionAvaluo] ([IdRevisionAvaluo], [Categoria], [Calificacion], [Observacion], [IdAvaluo_fk]) VALUES (11, N'Transmision', 8, N'Cambios suaves', 11)
INSERT [dbo].[RevisionAvaluo] ([IdRevisionAvaluo], [Categoria], [Calificacion], [Observacion], [IdAvaluo_fk]) VALUES (12, N'Frenos', 9, N'Buen funcionamiento', 12)
INSERT [dbo].[RevisionAvaluo] ([IdRevisionAvaluo], [Categoria], [Calificacion], [Observacion], [IdAvaluo_fk]) VALUES (13, N'Interior', 7, N'Desgaste leve', 13)
INSERT [dbo].[RevisionAvaluo] ([IdRevisionAvaluo], [Categoria], [Calificacion], [Observacion], [IdAvaluo_fk]) VALUES (14, N'Llantas', 8, N'Buen dibujo', 14)
INSERT [dbo].[RevisionAvaluo] ([IdRevisionAvaluo], [Categoria], [Calificacion], [Observacion], [IdAvaluo_fk]) VALUES (15, N'Suspension', 6, N'Requiere revisión', 15)
INSERT [dbo].[RevisionAvaluo] ([IdRevisionAvaluo], [Categoria], [Calificacion], [Observacion], [IdAvaluo_fk]) VALUES (16, N'Sistema electrico', 8, N'Detalle menor', 16)
INSERT [dbo].[RevisionAvaluo] ([IdRevisionAvaluo], [Categoria], [Calificacion], [Observacion], [IdAvaluo_fk]) VALUES (17, N'Motor', 10, N'Excelente estado', 17)
INSERT [dbo].[RevisionAvaluo] ([IdRevisionAvaluo], [Categoria], [Calificacion], [Observacion], [IdAvaluo_fk]) VALUES (18, N'Carroceria', 7, N'Golpe pequeño', 18)
INSERT [dbo].[RevisionAvaluo] ([IdRevisionAvaluo], [Categoria], [Calificacion], [Observacion], [IdAvaluo_fk]) VALUES (19, N'Transmision', 6, N'Requiere servicio', 19)
INSERT [dbo].[RevisionAvaluo] ([IdRevisionAvaluo], [Categoria], [Calificacion], [Observacion], [IdAvaluo_fk]) VALUES (20, N'Frenos', 8, N'Funcionamiento normal', 20)
INSERT [dbo].[RevisionAvaluo] ([IdRevisionAvaluo], [Categoria], [Calificacion], [Observacion], [IdAvaluo_fk]) VALUES (21, N'Interior', 9, N'Bien conservado', 21)
INSERT [dbo].[RevisionAvaluo] ([IdRevisionAvaluo], [Categoria], [Calificacion], [Observacion], [IdAvaluo_fk]) VALUES (22, N'Llantas', 7, N'Desgaste moderado', 22)
INSERT [dbo].[RevisionAvaluo] ([IdRevisionAvaluo], [Categoria], [Calificacion], [Observacion], [IdAvaluo_fk]) VALUES (23, N'Suspension', 9, N'Sin problemas', 23)
INSERT [dbo].[RevisionAvaluo] ([IdRevisionAvaluo], [Categoria], [Calificacion], [Observacion], [IdAvaluo_fk]) VALUES (24, N'Sistema electrico', 7, N'Falla menor', 24)
INSERT [dbo].[RevisionAvaluo] ([IdRevisionAvaluo], [Categoria], [Calificacion], [Observacion], [IdAvaluo_fk]) VALUES (25, N'Motor', 8, N'Buen funcionamiento', 25)
INSERT [dbo].[RevisionAvaluo] ([IdRevisionAvaluo], [Categoria], [Calificacion], [Observacion], [IdAvaluo_fk]) VALUES (26, N'Carroceria', 6, N'Reparación pendiente', 26)
INSERT [dbo].[RevisionAvaluo] ([IdRevisionAvaluo], [Categoria], [Calificacion], [Observacion], [IdAvaluo_fk]) VALUES (27, N'Transmision', 10, N'Excelente estado', 27)
INSERT [dbo].[RevisionAvaluo] ([IdRevisionAvaluo], [Categoria], [Calificacion], [Observacion], [IdAvaluo_fk]) VALUES (28, N'Frenos', 7, N'Requiere ajuste', 28)
INSERT [dbo].[RevisionAvaluo] ([IdRevisionAvaluo], [Categoria], [Calificacion], [Observacion], [IdAvaluo_fk]) VALUES (29, N'Interior', 8, N'Limpio y cuidado', 29)
INSERT [dbo].[RevisionAvaluo] ([IdRevisionAvaluo], [Categoria], [Calificacion], [Observacion], [IdAvaluo_fk]) VALUES (30, N'Llantas', 9, N'Buen estado', 30)
GO
INSERT [dbo].[TipoEmpleado] ([IdTipoE], [NombreTipo], [IdEmpleado_fk]) VALUES (1, N'Gerente', 1)
INSERT [dbo].[TipoEmpleado] ([IdTipoE], [NombreTipo], [IdEmpleado_fk]) VALUES (2, N'Vendedor', 2)
INSERT [dbo].[TipoEmpleado] ([IdTipoE], [NombreTipo], [IdEmpleado_fk]) VALUES (3, N'Mecánico', 3)
INSERT [dbo].[TipoEmpleado] ([IdTipoE], [NombreTipo], [IdEmpleado_fk]) VALUES (4, N'Cajero', 4)
INSERT [dbo].[TipoEmpleado] ([IdTipoE], [NombreTipo], [IdEmpleado_fk]) VALUES (5, N'Recepcionista', 5)
INSERT [dbo].[TipoEmpleado] ([IdTipoE], [NombreTipo], [IdEmpleado_fk]) VALUES (6, N'Administrador', 6)
INSERT [dbo].[TipoEmpleado] ([IdTipoE], [NombreTipo], [IdEmpleado_fk]) VALUES (7, N'Vendedor', 7)
INSERT [dbo].[TipoEmpleado] ([IdTipoE], [NombreTipo], [IdEmpleado_fk]) VALUES (8, N'Mecánico', 8)
INSERT [dbo].[TipoEmpleado] ([IdTipoE], [NombreTipo], [IdEmpleado_fk]) VALUES (9, N'Contador', 9)
INSERT [dbo].[TipoEmpleado] ([IdTipoE], [NombreTipo], [IdEmpleado_fk]) VALUES (10, N'Guardia', 10)
INSERT [dbo].[TipoEmpleado] ([IdTipoE], [NombreTipo], [IdEmpleado_fk]) VALUES (11, N'Gerente', 11)
INSERT [dbo].[TipoEmpleado] ([IdTipoE], [NombreTipo], [IdEmpleado_fk]) VALUES (12, N'Vendedor', 12)
INSERT [dbo].[TipoEmpleado] ([IdTipoE], [NombreTipo], [IdEmpleado_fk]) VALUES (13, N'Mecánico', 13)
INSERT [dbo].[TipoEmpleado] ([IdTipoE], [NombreTipo], [IdEmpleado_fk]) VALUES (14, N'Cajero', 14)
INSERT [dbo].[TipoEmpleado] ([IdTipoE], [NombreTipo], [IdEmpleado_fk]) VALUES (15, N'Recepcionista', 15)
INSERT [dbo].[TipoEmpleado] ([IdTipoE], [NombreTipo], [IdEmpleado_fk]) VALUES (16, N'Administrador', 16)
INSERT [dbo].[TipoEmpleado] ([IdTipoE], [NombreTipo], [IdEmpleado_fk]) VALUES (17, N'Vendedor', 17)
INSERT [dbo].[TipoEmpleado] ([IdTipoE], [NombreTipo], [IdEmpleado_fk]) VALUES (18, N'Mecánico', 18)
INSERT [dbo].[TipoEmpleado] ([IdTipoE], [NombreTipo], [IdEmpleado_fk]) VALUES (19, N'Contador', 19)
INSERT [dbo].[TipoEmpleado] ([IdTipoE], [NombreTipo], [IdEmpleado_fk]) VALUES (20, N'Guardia', 20)
INSERT [dbo].[TipoEmpleado] ([IdTipoE], [NombreTipo], [IdEmpleado_fk]) VALUES (21, N'Gerente', 21)
INSERT [dbo].[TipoEmpleado] ([IdTipoE], [NombreTipo], [IdEmpleado_fk]) VALUES (22, N'Vendedor', 22)
INSERT [dbo].[TipoEmpleado] ([IdTipoE], [NombreTipo], [IdEmpleado_fk]) VALUES (23, N'Mecánico', 23)
INSERT [dbo].[TipoEmpleado] ([IdTipoE], [NombreTipo], [IdEmpleado_fk]) VALUES (24, N'Cajero', 24)
INSERT [dbo].[TipoEmpleado] ([IdTipoE], [NombreTipo], [IdEmpleado_fk]) VALUES (25, N'Recepcionista', 25)
INSERT [dbo].[TipoEmpleado] ([IdTipoE], [NombreTipo], [IdEmpleado_fk]) VALUES (26, N'Administrador', 26)
INSERT [dbo].[TipoEmpleado] ([IdTipoE], [NombreTipo], [IdEmpleado_fk]) VALUES (27, N'Vendedor', 27)
INSERT [dbo].[TipoEmpleado] ([IdTipoE], [NombreTipo], [IdEmpleado_fk]) VALUES (28, N'Mecánico', 28)
INSERT [dbo].[TipoEmpleado] ([IdTipoE], [NombreTipo], [IdEmpleado_fk]) VALUES (29, N'Contador', 29)
INSERT [dbo].[TipoEmpleado] ([IdTipoE], [NombreTipo], [IdEmpleado_fk]) VALUES (30, N'Guardia', 30)
GO
INSERT [dbo].[Transmision] ([IdTransmision], [NombreTransmision]) VALUES (1, N'Manual')
INSERT [dbo].[Transmision] ([IdTransmision], [NombreTransmision]) VALUES (2, N'Automática')
INSERT [dbo].[Transmision] ([IdTransmision], [NombreTransmision]) VALUES (3, N'CVT')
INSERT [dbo].[Transmision] ([IdTransmision], [NombreTransmision]) VALUES (4, N'Doble embrague (DCT)')
INSERT [dbo].[Transmision] ([IdTransmision], [NombreTransmision]) VALUES (5, N'Automatizada (AMT)')
GO
ALTER TABLE [dbo].[Agencia]  WITH CHECK ADD  CONSTRAINT [FK_Agencia_Ciudad] FOREIGN KEY([IdCiudad_fk])
REFERENCES [dbo].[Ciudad] ([IdCiudad])
GO
ALTER TABLE [dbo].[Agencia] CHECK CONSTRAINT [FK_Agencia_Ciudad]
GO
ALTER TABLE [dbo].[Automovil]  WITH CHECK ADD  CONSTRAINT [FK_Automovil_Color] FOREIGN KEY([IdColor_fk])
REFERENCES [dbo].[Color] ([IdColor])
GO
ALTER TABLE [dbo].[Automovil] CHECK CONSTRAINT [FK_Automovil_Color]
GO
ALTER TABLE [dbo].[Automovil]  WITH CHECK ADD  CONSTRAINT [FK_Automovil_EstatusAuto] FOREIGN KEY([IdTransmision_fk])
REFERENCES [dbo].[EstatusAuto] ([IdEstatusAuto])
GO
ALTER TABLE [dbo].[Automovil] CHECK CONSTRAINT [FK_Automovil_EstatusAuto]
GO
ALTER TABLE [dbo].[Automovil]  WITH CHECK ADD  CONSTRAINT [FK_Automovil_Modelo] FOREIGN KEY([IdModelo_fk])
REFERENCES [dbo].[Modelo] ([IdModelo])
GO
ALTER TABLE [dbo].[Automovil] CHECK CONSTRAINT [FK_Automovil_Modelo]
GO
ALTER TABLE [dbo].[Automovil]  WITH CHECK ADD  CONSTRAINT [FK_Automovil_Transmision] FOREIGN KEY([IdTransmision_fk])
REFERENCES [dbo].[Transmision] ([IdTransmision])
GO
ALTER TABLE [dbo].[Automovil] CHECK CONSTRAINT [FK_Automovil_Transmision]
GO
ALTER TABLE [dbo].[AutoPublicacion]  WITH CHECK ADD  CONSTRAINT [FK_AutoPublicacion_Automovil] FOREIGN KEY([IdAuto_fk])
REFERENCES [dbo].[Automovil] ([IdAuto])
GO
ALTER TABLE [dbo].[AutoPublicacion] CHECK CONSTRAINT [FK_AutoPublicacion_Automovil]
GO
ALTER TABLE [dbo].[AutoPublicacion]  WITH CHECK ADD  CONSTRAINT [FK_AutoPublicacion_Publicacion] FOREIGN KEY([IdPublicacion_fk])
REFERENCES [dbo].[Publicacion] ([IdPublicacion])
GO
ALTER TABLE [dbo].[AutoPublicacion] CHECK CONSTRAINT [FK_AutoPublicacion_Publicacion]
GO
ALTER TABLE [dbo].[Avaluo]  WITH CHECK ADD  CONSTRAINT [FK_Avaluo_Empleado] FOREIGN KEY([IdEmpleado_fk])
REFERENCES [dbo].[Empleado] ([IdEmpleado])
GO
ALTER TABLE [dbo].[Avaluo] CHECK CONSTRAINT [FK_Avaluo_Empleado]
GO
ALTER TABLE [dbo].[Ciudad]  WITH CHECK ADD  CONSTRAINT [FK_Ciudad_Estado] FOREIGN KEY([IdEstado_fk])
REFERENCES [dbo].[Estado] ([IdEstado])
GO
ALTER TABLE [dbo].[Ciudad] CHECK CONSTRAINT [FK_Ciudad_Estado]
GO
ALTER TABLE [dbo].[Estado]  WITH CHECK ADD  CONSTRAINT [FK_Estado_Pais] FOREIGN KEY([IdPais_fk])
REFERENCES [dbo].[Pais] ([IdPais])
GO
ALTER TABLE [dbo].[Estado] CHECK CONSTRAINT [FK_Estado_Pais]
GO
ALTER TABLE [dbo].[EstatusAvaluo1]  WITH CHECK ADD  CONSTRAINT [FK_EstatusAvaluo1_Avaluo] FOREIGN KEY([IdAvaluo_fk])
REFERENCES [dbo].[Avaluo] ([IdAvaluo])
GO
ALTER TABLE [dbo].[EstatusAvaluo1] CHECK CONSTRAINT [FK_EstatusAvaluo1_Avaluo]
GO
ALTER TABLE [dbo].[FotoAuto]  WITH CHECK ADD  CONSTRAINT [FK_FotoAuto_Automovil] FOREIGN KEY([IdAuto_fk])
REFERENCES [dbo].[Automovil] ([IdAuto])
GO
ALTER TABLE [dbo].[FotoAuto] CHECK CONSTRAINT [FK_FotoAuto_Automovil]
GO
ALTER TABLE [dbo].[Modelo]  WITH CHECK ADD  CONSTRAINT [FK_Modelo_Marca] FOREIGN KEY([IdMarca_fk])
REFERENCES [dbo].[Marca] ([IdMarca])
GO
ALTER TABLE [dbo].[Modelo] CHECK CONSTRAINT [FK_Modelo_Marca]
GO
ALTER TABLE [dbo].[OrdenPieza]  WITH CHECK ADD  CONSTRAINT [FK_OrdenPieza_OrdenReparacion] FOREIGN KEY([IdOrdenReparacion_fk])
REFERENCES [dbo].[OrdenReparacion] ([IdOrdenReparacion])
GO
ALTER TABLE [dbo].[OrdenPieza] CHECK CONSTRAINT [FK_OrdenPieza_OrdenReparacion]
GO
ALTER TABLE [dbo].[OrdenPieza]  WITH CHECK ADD  CONSTRAINT [FK_OrdenPieza_Pieza] FOREIGN KEY([IdPieza_fk])
REFERENCES [dbo].[Pieza] ([IdPieza])
GO
ALTER TABLE [dbo].[OrdenPieza] CHECK CONSTRAINT [FK_OrdenPieza_Pieza]
GO
ALTER TABLE [dbo].[OrdenReparacion]  WITH CHECK ADD  CONSTRAINT [FK_OrdenReparacion_Automovil] FOREIGN KEY([IdAuto_fk])
REFERENCES [dbo].[Automovil] ([IdAuto])
GO
ALTER TABLE [dbo].[OrdenReparacion] CHECK CONSTRAINT [FK_OrdenReparacion_Automovil]
GO
ALTER TABLE [dbo].[OrdenReparacion]  WITH CHECK ADD  CONSTRAINT [FK_OrdenReparacion_Cliente] FOREIGN KEY([IdCliente_fk])
REFERENCES [dbo].[Cliente] ([IdCliente])
GO
ALTER TABLE [dbo].[OrdenReparacion] CHECK CONSTRAINT [FK_OrdenReparacion_Cliente]
GO
ALTER TABLE [dbo].[OrdenReparacion]  WITH CHECK ADD  CONSTRAINT [FK_OrdenReparacion_Empleado] FOREIGN KEY([IdEmpleado_fk])
REFERENCES [dbo].[Empleado] ([IdEmpleado])
GO
ALTER TABLE [dbo].[OrdenReparacion] CHECK CONSTRAINT [FK_OrdenReparacion_Empleado]
GO
ALTER TABLE [dbo].[RevisionAvaluo]  WITH CHECK ADD  CONSTRAINT [FK_RevisionAvaluo_Avaluo] FOREIGN KEY([IdAvaluo_fk])
REFERENCES [dbo].[Avaluo] ([IdAvaluo])
GO
ALTER TABLE [dbo].[RevisionAvaluo] CHECK CONSTRAINT [FK_RevisionAvaluo_Avaluo]
GO
ALTER TABLE [dbo].[TipoEmpleado]  WITH CHECK ADD  CONSTRAINT [FK_TipoEmpleado_Empleado] FOREIGN KEY([IdEmpleado_fk])
REFERENCES [dbo].[Empleado] ([IdEmpleado])
GO
ALTER TABLE [dbo].[TipoEmpleado] CHECK CONSTRAINT [FK_TipoEmpleado_Empleado]
GO
