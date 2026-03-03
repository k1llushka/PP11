create database бд_авторы_брокеркодж;

use бд_авторы_брокеркодж;

create table контрагенты (
    код_контрагента int identity(1,1) primary key,
    наименование nvarchar(255) not null,
    инн nvarchar(12) not null unique,
    кпп nvarchar(9),
    адрес nvarchar(max),
    телефон nvarchar(20),
    email nvarchar(100),
    дата_создания datetime default getdate()
);

create table должности (
    код_должности int identity(1,1) primary key,
    название_должности nvarchar(100) not null,
    оклад decimal(12,2)
);

create table отделы (
    код_отдела int identity(1,1) primary key,
    название_отдела nvarchar(150) not null
);

create table сотрудники (
    код_сотрудника int identity(1,1) primary key,
    фио nvarchar(255) not null,
    код_должности int,
    код_отдела int,
    телефон nvarchar(20),
    email nvarchar(100),
    дата_приема date
);

create table проекты (
    код_проекта int identity(1,1) primary key,
    название_проекта nvarchar(255) not null,
    описание nvarchar(max),
    дата_начала date,
    дата_окончания date,
    код_контрагента int
);

create table этапы_проекта (
    код_этапа int identity(1,1) primary key,
    код_проекта int,
    название_этапа nvarchar(200),
    дата_начала date,
    дата_окончания date,
    статус nvarchar(50)
);

create table договоры (
    код_договора int identity(1,1) primary key,
    номер_договора nvarchar(50) not null unique,
    дата_договора date,
    код_проекта int,
    сумма decimal(15,2),
    код_сотрудника int
);

create table типы_документов (
    код_типа int identity(1,1) primary key,
    название_типа nvarchar(100) not null unique,
    описание nvarchar(max)
);

create table документы (
    код_документа int identity(1,1) primary key,
    имя_файла nvarchar(255),
    путь_к_файлу nvarchar(max),
    дата_загрузки datetime default getdate(),
    код_договора int,
    код_типа int,
    код_сотрудника int
);

create table результаты_ocr (
    код_ocr int identity(1,1) primary key,
    код_документа int,
    распознанный_текст nvarchar(max),
    распознанная_сумма decimal(15,2),
    распознанная_дата date,
    уровень_достоверности decimal(5,2),
    дата_обработки datetime default getdate()
);

create table счета (
    код_счета int identity(1,1) primary key,
    номер_счета nvarchar(50),
    дата_счета date,
    код_договора int,
    общая_сумма decimal(15,2),
    статус nvarchar(50)
);

create table платежи (
    код_платежа int identity(1,1) primary key,
    код_счета int,
    дата_платежа date,
    сумма decimal(15,2),
    способ_оплаты nvarchar(50)
);

create table сметы (
    код_сметы int identity(1,1) primary key,
    код_проекта int,
    общая_стоимость decimal(15,2),
    утверждена bit default 0,
    дата_создания datetime default getdate()
);

create table строительные_объекты (
    код_объекта int identity(1,1) primary key,
    код_проекта int,
    название_объекта nvarchar(255),
    местоположение nvarchar(max),
    площадь decimal(10,2)
);

create table материалы (
    код_материала int identity(1,1) primary key,
    название_материала nvarchar(255),
    единица_измерения nvarchar(50),
    цена decimal(10,2)
);

create table использование_материалов (
    код_использования int identity(1,1) primary key,
    код_объекта int,
    код_материала int,
    количество decimal(10,2),
    дата_использования date
);

alter table сотрудники
add constraint fk_сотрудники_должности
foreign key (код_должности) references должности(код_должности);

alter table сотрудники
add constraint fk_сотрудники_отделы
foreign key (код_отдела) references отделы(код_отдела);

alter table проекты
add constraint fk_проекты_контрагенты
foreign key (код_контрагента) references контрагенты(код_контрагента);

alter table этапы_проекта
add constraint fk_этапы_проекта
foreign key (код_проекта) references проекты(код_проекта);

alter table договоры
add constraint fk_договоры_проекты
foreign key (код_проекта) references проекты(код_проекта);

alter table договоры
add constraint fk_договоры_сотрудники
foreign key (код_сотрудника) references сотрудники(код_сотрудника);

alter table документы
add constraint fk_документы_договоры
foreign key (код_договора) references договоры(код_договора);

alter table документы
add constraint fk_документы_типы
foreign key (код_типа) references типы_документов(код_типа);

alter table документы
add constraint fk_документы_сотрудники
foreign key (код_сотрудника) references сотрудники(код_сотрудника);

alter table результаты_ocr
add constraint fk_ocr_документы
foreign key (код_документа) references документы(код_документа);

alter table счета
add constraint fk_счета_договоры
foreign key (код_договора) references договоры(код_договора);

alter table платежи
add constraint fk_платежи_счета
foreign key (код_счета) references счета(код_счета);

alter table сметы
add constraint fk_сметы_проекты
foreign key (код_проекта) references проекты(код_проекта);

alter table строительные_объекты
add constraint fk_объекты_проекты
foreign key (код_проекта) references проекты(код_проекта);

alter table использование_материалов
add constraint fk_использование_объекты
foreign key (код_объекта) references строительные_объекты(код_объекта);

alter table использование_материалов
add constraint fk_использование_материалы
foreign key (код_материала) references материалы(код_материала);