-- `clinica veterinaria`.animals definição

CREATE TABLE `animals` (
  `ID` int(11) NOT NULL AUTO_INCREMENT,
  `name` varchar(100) DEFAULT NULL,
  `escape_attempts` int(11) DEFAULT NULL,
  `neutered` bit(1) DEFAULT NULL,
  `weight_kg` decimal(10,0) DEFAULT NULL,
  `species_id` int(11) DEFAULT NULL,
  `owner_id` int(11) DEFAULT NULL,
  PRIMARY KEY (`ID`),
  KEY `fk_species` (`species_id`),
  KEY `fk_owners` (`owner_id`),
  CONSTRAINT `fk_owners` FOREIGN KEY (`owner_id`) REFERENCES `owners` (`ID`),
  CONSTRAINT `fk_species` FOREIGN KEY (`species_id`) REFERENCES `species` (`ID`)
) ENGINE=InnoDB AUTO_INCREMENT=11 DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_uca1400_ai_ci;

-- `clinica veterinaria`.specializations definição

CREATE TABLE `specializations` (
  `vets_id` int(11) NOT NULL,
  `species_id` int(11) NOT NULL,
  KEY `vets_id` (`vets_id`),
  KEY `species_id` (`species_id`),
  CONSTRAINT `specializations_ibfk_1` FOREIGN KEY (`vets_id`) REFERENCES `vets` (`ID`) ON UPDATE CASCADE,
  CONSTRAINT `specializations_ibfk_2` FOREIGN KEY (`species_id`) REFERENCES `species` (`ID`) ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_uca1400_ai_ci;