CREATE DATABASE wasabi_db;

USE wasabi_db;

CREATE TABLE `wasabi_daily` (
  `id_safra_fk` INT NOT NULL,
  `data_hora` DATETIME DEFAULT current_timestamp,
  `nivel_luminosidade` VARCHAR(45) NOT NULL,
  /* INDEX `fk_wasabi_daily_safra_wasabi1_idx` (`id_safra_fk` ASC) VISIBLE, */
  CONSTRAINT `fk_wasabi_daily_safra_wasabi1`
    FOREIGN KEY (`id_safra_fk`)
    REFERENCES `safra_wasabi` (`id_safra`));