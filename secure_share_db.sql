-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Generation Time: Jun 07, 2026 at 08:05 AM
-- Server version: 10.4.32-MariaDB
-- PHP Version: 8.0.30

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `secure_share_db`
--

-- --------------------------------------------------------

--
-- Table structure for table `audit_logs`
--

CREATE TABLE `audit_logs` (
  `id` int(11) NOT NULL,
  `user_id` int(11) DEFAULT NULL,
  `action` varchar(50) NOT NULL,
  `ip_address` varchar(45) NOT NULL,
  `user_agent` varchar(255) NOT NULL,
  `status` enum('SUCCESS','FAILED') NOT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `audit_logs`
--

INSERT INTO `audit_logs` (`id`, `user_id`, `action`, `ip_address`, `user_agent`, `status`, `created_at`) VALUES
(108, 30, 'Login', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64; rv:151.0) Gecko/20100101 Firefox/151.0', 'SUCCESS', '2026-06-02 02:04:49'),
(112, 31, 'Login', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64; rv:151.0) Gecko/20100101 Firefox/151.0', 'SUCCESS', '2026-06-07 05:28:04'),
(113, 31, 'Login', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64; rv:151.0) Gecko/20100101 Firefox/151.0', 'SUCCESS', '2026-06-07 06:00:40');

-- --------------------------------------------------------

--
-- Table structure for table `download_tokens`
--

CREATE TABLE `download_tokens` (
  `id` int(11) NOT NULL,
  `file_id` int(11) NOT NULL,
  `user_id` int(11) NOT NULL,
  `token` varchar(64) NOT NULL,
  `is_used` tinyint(1) DEFAULT 0,
  `expires_at` datetime NOT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `download_tokens`
--

INSERT INTO `download_tokens` (`id`, `file_id`, `user_id`, `token`, `is_used`, `expires_at`, `created_at`) VALUES
(16, 11, 30, '3c4684f56a09e4a84e6bb52caa49f639', 1, '2026-06-07 12:32:27', '2026-06-07 05:27:27'),
(17, 12, 31, '06da20a3c7417b4401c49d345be0a0c3', 1, '2026-06-07 12:33:15', '2026-06-07 05:28:15');

-- --------------------------------------------------------

--
-- Table structure for table `files`
--

CREATE TABLE `files` (
  `id` int(11) NOT NULL,
  `uploader_id` int(11) DEFAULT NULL,
  `file_name` varchar(255) NOT NULL,
  `file_path` varchar(255) NOT NULL,
  `file_size` int(11) NOT NULL,
  `encrypted_aes_key` text NOT NULL,
  `uploaded_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `files`
--

INSERT INTO `files` (`id`, `uploader_id`, `file_name`, `file_path`, `file_size`, `encrypted_aes_key`, `uploaded_at`) VALUES
(11, 29, 'កិច្ចការសីលធម៌វិជ្ជាជីវៈសប្ដាហ៍ទី៤.pdf', '../uploads/enc_6a1e39cf86090.dat', 99763, 'BfD5DqiKVVKM0L9tWeVXt4wUvCQidLKDk9+YEQIUbVb5gGeBJ8vJfa8EerHFyKecSBFmzIGBnnG/K5ZOXtW52zXVI7XV+Gtm+IvaS+k4LW2fPYUYJVJm3EMtlrbYPannbVYHKSXP+Ym2wnarnTr+wMN/fE2+RBQSiCn2qkqYfsLUkScS34LRxBCBLUOVc3ziq+hwU3wPMCrzM/79XXvGtKkE53RwlPq73DE+tRwwr3u7EW5ahLoc+WbIdCbL0ryR9RxZNNxZRMf2pv4uGOy31leiLcTVLvJG57XJnLVTtSm4nWnvloHDfXxUUXYWJn8REIU3mw7WRrtyYD90F8Qkew==', '2026-06-02 02:02:55'),
(12, 29, 'ចូរប្រើប្រាស់ទិន្នន័យក្នុងរូបភាព ដើម្បីឆ្លើយសំណួរខាងក្រោម៖.pdf', '../uploads/enc_6a1e3d34944c7.dat', 57217, 'p33LDb9qV+Hi8xNzsTt1tlQJUDx0WZlVSdpjef5H1ONBHod8uT6tUnm1Z/96kMwVJezuqHu5hEob9fKXrt6kKQeOOfBj9+Pj3AQfMdiCJM00VSXY48FrSLFTnPp2SVoMXGabH7c0Wi0k2kh/ftoldTBdaKTneykCWiGzLm58mXfKzxUD6PmQ0wGdNVKDilJXz1Q8/aRtDENPkXvpzPJ5Stuzb4het3FHjMq8bdHLJWfVVvocmlQQyPXchU63eYCKLyK8rE79f/Ij+8Q/q1opVjLmcGCM7PEH0V6DvJuYEXtRbCPzALAE8G2M29TnsslOdajyFZOUaNzjkk4Z2YJEcw==', '2026-06-02 02:17:24');

-- --------------------------------------------------------

--
-- Table structure for table `file_shares`
--

CREATE TABLE `file_shares` (
  `id` int(11) NOT NULL,
  `file_id` int(11) DEFAULT NULL,
  `shared_by_id` int(11) DEFAULT NULL,
  `shared_with_id` int(11) DEFAULT NULL,
  `encrypted_key_for_receiver` text NOT NULL,
  `shared_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `file_shares`
--

INSERT INTO `file_shares` (`id`, `file_id`, `shared_by_id`, `shared_with_id`, `encrypted_key_for_receiver`, `shared_at`) VALUES
(21, 11, 29, 30, 'G9Ej1shS8Hm4bnlljKVFdaPR9UcMovWC9yDa/8kuR8IIZvVbuDQR7PlUxhfhMgZyl7IIQ4vXjOUUIf2qo3Ih4c5kz1024c1qIglZqhc3ofHfoo1R6myzLq1UKSX/9i+gt1o6w4zKx6l3WTXsJeOB5MHJ1/Pm4MELHoMGaI+q8M8FmaStOwdOK+auMPhCCw+IRHnWNy6bszv3aJ5fb5ALZnWWOuV7fbnkvUewIvORn2NsVgbOk8nXKKXToaiq+guhQFkySVCWOCxK+rBMfp4IkkEwm+7/NqKM53t/CMn3a+b+RCSeOwujyRC/xA7ZJKhDvDrA9/Ou5l/qkLJZAQkK3Q==', '2026-06-02 02:04:33'),
(22, 12, 29, 31, 'ZL/YGV1WExmrSQ/2xGzo2x1Kjx41SSXAtMBHapMXVs6g9Lh6D2HlVQtiY8iz2ZnVXrNOyDD78VsC9WjiSAe2dShRItYH+fgWYIXFyKzYU7TZspEyO798Zj+PXizVRkOt0JBtuuelMk3HQk69wsQcF4hoeEsb1hojlgXhEquzc2T9jUQWL0AX3Ybh6baCaqkuCpdjUp7kEhZrVNSTql4q0yFbKhafCIVgcF9tK4DCfePSoVNftJnR5sYEFog1ke2xvCD6ZszxDTYE6E2S9/c7LTQWlIFs4Q0uORrF5tc2Sz+lLI+IuyHkFafAKpg71oi+BsNhIE0qH/iW5n3TGfdFCQ==', '2026-06-02 02:28:29');

-- --------------------------------------------------------

--
-- Table structure for table `users`
--

CREATE TABLE `users` (
  `id` int(11) NOT NULL,
  `username` varchar(50) NOT NULL,
  `email` varchar(100) NOT NULL,
  `password_hash` varchar(255) NOT NULL,
  `public_key` text DEFAULT NULL,
  `private_key` text DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `users`
--

INSERT INTO `users` (`id`, `username`, `email`, `password_hash`, `public_key`, `private_key`, `created_at`) VALUES
(29, 'babo', 'phearomhr1404net@gmail.com', '$2y$10$tdiPXhLVTP1LHWwTNk8TwOJS9Op4ElFiCwj1m.azTcOT1gpfAmb62', '-----BEGIN PUBLIC KEY-----\nMIIBIjANBgkqhkiG9w0BAQEFAAOCAQ8AMIIBCgKCAQEAt71FUOqRllJ3zlKEr81m\nAbHbrb6OE+0JnEhJud/ECZNudurMrH/YQ22eGVSBPVy1CXHl8L6nlsXxMe7RdugM\nuGsgrX3ECD1Wja/XSvDLuNKwObZQzyW2ed7E1qsRHUtTePGuDBw8IqMCs4QZNetF\nqx5ihaGruv/jupKOucvGrIEh2Ht2iLrlHLPyTIqTHXN2W/JIeTQbuE1fURyedmCh\nAfehZw2+/jslRM8kHY+IIjg26SowVYYaxXXESmb+4iewfbDBa6qpD+sheEBFhbpS\nbkix64tiqb+Yhnf3sTtGUVDTYjeyv5AMjngORyVhB52FNb8WKfGl7qpo73P6f2dd\nZwIDAQAB\n-----END PUBLIC KEY-----\n', '-----BEGIN PRIVATE KEY-----\nMIIEvAIBADANBgkqhkiG9w0BAQEFAASCBKYwggSiAgEAAoIBAQC3vUVQ6pGWUnfO\nUoSvzWYBsdutvo4T7QmcSEm538QJk2526sysf9hDbZ4ZVIE9XLUJceXwvqeWxfEx\n7tF26Ay4ayCtfcQIPVaNr9dK8Mu40rA5tlDPJbZ53sTWqxEdS1N48a4MHDwiowKz\nhBk160WrHmKFoau6/+O6ko65y8asgSHYe3aIuuUcs/JMipMdc3Zb8kh5NBu4TV9R\nHJ52YKEB96FnDb7+OyVEzyQdj4giODbpKjBVhhrFdcRKZv7iJ7B9sMFrqqkP6yF4\nQEWFulJuSLHri2Kpv5iGd/exO0ZRUNNiN7K/kAyOeA5HJWEHnYU1vxYp8aXuqmjv\nc/p/Z11nAgMBAAECggEAA/EdkZTWtsDiLRz8F8FyVMr6CYozBh5pvF6YplI0pHfz\nQL3c0j6T5y5s2+JCO4zHnYJCCp4sfkGU4Rtchw6HZ1V1CAPQttSKDNQe7E6qMDbk\n7PgKV8dZWNf8pRZacaRyEAAvWbcpWxzgK/XDjLKVdgxa1L8ZLhPbUN9gDIBgrMa3\nInnXP/Elx4WJlAkTEkcnfRcl1f/q7nIMsn92BwmjcgVAif4k7xAIhVGplLt1ZgQv\nxNIZ7cT2k/oW6HWS4eQ/yjmMu50P42HrgyfO8MJI3CaZA1iltouNHGYlQyInRaV5\niGRdchP/naYTk/CFnE6IGRGUAKl0psmwcMTDIIlZYQKBgQDc3mwCw48ZYl6lqPlG\n52Z0xO0Y32htQmLi9iVy+ziBfiOsnUN9npyrU71rdD6BvgyuPxRBdEMIVmrB6q51\nmDPNcYRYZVlhum5XhwD4lXovPast0vSl64SysXyYVcr07iLKTT0ZfiXjDca2cXqX\nMEfCYXkGhuDJNiHJ6OSvWPj5WQKBgQDU9vgyQxiL4Q7RRMTOVPZ4n6ThdoSAgtjM\nXpQGPyHYM/OJIuIe7F7TRvnjMgyKT30ks/EEY3dyZi6JAsYhPQBTfBbANbHevaua\nCtyY8XvtlH38pB8aHQtBm5S+KxzaWHu/6UyQEi0KP+3u9Joeib6QSNygKYmFpM6t\n32BWM9F0vwKBgDXJlNQ3e6na4uHE/K/funvFWVgtT+kLubk76HLP6zrd1SI8SitV\nbSHsCr0YWgCOn9fvVKd8ALcPFICU/ld08WietHQyeknqdOSr4/ilrlPC2OUX8qxV\nZsN9pbITcpGjTKWnmbGTnvZkbHgRuqEHCPK1ehu0zRkzLZdWOBrbuAZBAoGAMzZw\n2SVpcbndZlWzPisQWlGJxO5LTtwoZn0X+6iS6vsTRZct6WHOK+CVlx0iBuC2p2ze\nOL/yqYAJEMmp+7Q/r9PXZMGE1Jun+JNEGUN5GdjrsyWElTMG0fAoBNM5TQiaObxQ\nvRSh4CUfgqcvqMhXGztqUtmqSIkpaoadFB3B8OECgYAZxeqEVjUx6EdhjHIt8Fqr\nkJdjIt0NRWs+OpOk3NDZ9SN1UjZpzqZPEe7o3M0D6hkgewTRZPvR81g30whKga1T\nEmMwSXEwcSdRce7LgDsAJA1JFMScndnz5hfqPmRvSto5Dclm6R06fGJj492jCdw+\nutrqbG+meEXGjLIqlVRLpg==\n-----END PRIVATE KEY-----\n', '2026-05-28 15:38:48'),
(30, 'phearom', 'horsebmw30@gmail.com', '$2y$10$kuDbezRFh.8eOkTj5Ow54OlXhJkRqMknTGq71/J.KDULz7RoTf3PK', '-----BEGIN PUBLIC KEY-----\nMIIBIjANBgkqhkiG9w0BAQEFAAOCAQ8AMIIBCgKCAQEAvR8MgaDOEpRuPV8cV/yp\nvewAT7cWwIRNV9MI7pEsfHAo6+VEtnTThAY2DTJILsCLFSSqal5BXmjcppym1zbq\n5jD76wbHExmP1Bv9yH2jxALrfQJRaj35vIePSmCOHIaBriQBrtuXpnRXcw9deKXw\ndRuqLbmC9BQC8vbcQyRJ1n9mdbn7UP5ElKYe3ETSmQ8immbOfOLJeRryRQDhCkD0\nltDRZ32l8R9rCx9gB7DCqJz+qHofK7ur29R8F0iA+/i7fxV4KS80TA2t4in8alz/\nf9IxnS4vo9ORS0n3NPGD1OW0h2nI9UgP9qWrJZ7LNfGrKMbNE+gC0R1ZkR7imKq3\nJwIDAQAB\n-----END PUBLIC KEY-----\n', '-----BEGIN PRIVATE KEY-----\nMIIEvQIBADANBgkqhkiG9w0BAQEFAASCBKcwggSjAgEAAoIBAQC9HwyBoM4SlG49\nXxxX/Km97ABPtxbAhE1X0wjukSx8cCjr5US2dNOEBjYNMkguwIsVJKpqXkFeaNym\nnKbXNurmMPvrBscTGY/UG/3IfaPEAut9AlFqPfm8h49KYI4choGuJAGu25emdFdz\nD114pfB1G6otuYL0FALy9txDJEnWf2Z1uftQ/kSUph7cRNKZDyKaZs584sl5GvJF\nAOEKQPSW0NFnfaXxH2sLH2AHsMKonP6oeh8ru6vb1HwXSID7+Lt/FXgpLzRMDa3i\nKfxqXP9/0jGdLi+j05FLSfc08YPU5bSHacj1SA/2paslnss18asoxs0T6ALRHVmR\nHuKYqrcnAgMBAAECggEAAh+3JD2KEutX0Zif2N0diuR7nGmR99eEhtf34bX/qeYY\nj42jl+j39yOat8s4xE2lQjeHMmqckVLcJ4La3M/hE3S5X4pT8gL3eopV70p57Fmc\nC2tbPrYzd8qN8WfkMK3SBwKggjY1HclwsfoaMqCqcqY84waSUetnnRLoplhh++at\nZQhNegER7XpmMFnsVkP4ETNgA846dorYcUVYkWNjvcffYsA0ODvc2uNu3sYQvoVp\n01O6b8sx3ggGeAdbX9h/S3+AABFPT8C57uz8ddhILXAzTO/hDfV4bDUwLePRxA2B\nRZw+9VIyPIozcPcEy6UE///K368ivMB3V+yUlA7SAQKBgQD49ypkn4/ziCNcU5rP\ncOxv/Br+zY7zZGP40jqid1+MRnuhSsD5gV5VJSYBAfNwdrGsjZu6kU2INOQfUXr3\nfNIwN6/a0chM8VTlRa5qmkvBD1axK+iRKHz86m9ZeUZ/SXYYVICUQSJfs+3YoRtI\nuoZnsICAYt+pVSG1Luq1W+LvyQKBgQDCdwOV5AX+E1qHJHODF1VdV4ibGa17YMgF\n7fp5cuUwQSmm2hjblq6erjjCbcMN0SszPRxjYNG8ROOqqruoYfpSPK+HOx7Fl+0R\nFIK9WYxd1065Fx9cc4DhtSnJLyWSgI8mPued5dUlkd7JEZIzpIbdjN5YAQeB3wrp\n0CSylKRHbwKBgGk/S6uYDKm9/nzUVxikuz8oC112Fp1r7htM/D6cSkcpsK/hwyx2\n9SL3flZktb3wX3H7tz6qmGUhPuLCdkJTgSOjFvNhRdTJHMODrpUgPzARROvHDRz4\nScY9cO8ZJqU+r+7fIjAKTPa6QK0Yhkk7mQASjHA53CVgeMx4Vf5vJsOJAoGBAMHj\npfiKDIuCQm2iI2XeGufhQbvbA0STf3uiBm2W5/qPzfalV8mBWIOwE7mPdL5PAjKp\nSKexPgzn5tMgPdCqN8pM5XoAsTKzwtOXzq76HODnrn8PFd647xSb65jC4ERM1+17\nJLYjFLzLzwRM96dz8F/vdzTpedG8UAZF2IERgSYTAoGAKTUb63VXautp65cX1UEk\nPrhZjScR8cg4EI3U/yuiUMEkCuJ8mZr6ufrrg5Nyq5fkQOg02fGfc18y2vpknAIK\ncw0NTC3mPkF6u84jdEwK1ONld90o2lyrPkN88hJ9Ned0knvV7DwgTzunLrMYHwep\nLvEb50NjXtjGx9JJhlyTEWg=\n-----END PRIVATE KEY-----\n', '2026-05-28 15:51:22'),
(31, 'nmu', 'websitemy16@gmail.com', '$2y$10$Suyr06FN.fK2L8ikEPcvUeRNhotHCPQHEKMDLCuXHR0hKKFmdAYOe', '-----BEGIN PUBLIC KEY-----\nMIIBIjANBgkqhkiG9w0BAQEFAAOCAQ8AMIIBCgKCAQEAojMKwguwiHoKxzrOfAjM\n5ggppvx5dQzuZpbjAVAr2MkpSiCJHr1zuhxCM1V/1xXcmBWOAybkeEnUZlf96Ebs\n9DyS+rj5OjaIMKDyEvhPvm04HEHf8NJv7zHEQsByfH9PijtZmEKImp+/5x+WdGFm\n6MwBgxQLYisdRawU7PXSJeocyMPc2VUbQV/TUeLBFzPTxt44a9M3DJVF8zPT6Jf+\nzUfqSkM+MgTHoGfow455ubnzYIrGggeoskM8sERb4Ewh9PdwoO9ZqYcSivC15G0Q\n3sI0I5zTYf7l16qwghsQu+rq7ByOYw5WRPqbcBJSmtRDHx07atA/ECrdxwjJH7rE\nbwIDAQAB\n-----END PUBLIC KEY-----\n', '-----BEGIN PRIVATE KEY-----\nMIIEvQIBADANBgkqhkiG9w0BAQEFAASCBKcwggSjAgEAAoIBAQCiMwrCC7CIegrH\nOs58CMzmCCmm/Hl1DO5mluMBUCvYySlKIIkevXO6HEIzVX/XFdyYFY4DJuR4SdRm\nV/3oRuz0PJL6uPk6NogwoPIS+E++bTgcQd/w0m/vMcRCwHJ8f0+KO1mYQoian7/n\nH5Z0YWbozAGDFAtiKx1FrBTs9dIl6hzIw9zZVRtBX9NR4sEXM9PG3jhr0zcMlUXz\nM9Pol/7NR+pKQz4yBMegZ+jDjnm5ufNgisaCB6iyQzywRFvgTCH093Cg71mphxKK\n8LXkbRDewjQjnNNh/uXXqrCCGxC76ursHI5jDlZE+ptwElKa1EMfHTtq0D8QKt3H\nCMkfusRvAgMBAAECggEAIUNWcXT0PwjILRNiRQ2I96O05wnf3qFIQsGuzBYk59BZ\nJ1qExEkV8pTY/q4KCZHyKz5AYWUYdZKufE6PQ5NIBM5nVgOZGNcWFuLqwfkqYWME\nnsbjpf+B9Qu/s/DDicSSC0cgmJkMaqlYMY3IzRUshZFQvhDeRMOSvTcNE4tWDXAh\n4t+YfqLuMDzDd8ygPBnZC0MgSi2bmtc4QUWltOXS076YkygzshtgsVdX/4LcVbQr\nNM/L5qjVnJAyxviFKJ7HqXfpBgJeYf/HfZmTpgo+uM3AEKn4hUjTQ9pzpnkl8tkF\n1QXlDgypnRboOoTdZ2fqiRikCnm+44BSpRQ/+52QAQKBgQDMZ9pLtNXAXmmYuF46\nDroCpf0UQg9xJLydgqKe+wwo8blurZ1qUQkvFe6EzfEv5jU+gBjobKiWDKpK4EtM\n7iDBbAO957Wz8rDsYlRIQ63h44loE8wkd/kL4Gb9+iyBtENs7V6u5esd2LZt2f7o\nY6Y/ixg0d780V7TiFYCHCJVc8QKBgQDLI+6ICIvpJmkNtnfhE49bZJwLh13fWD/p\nzUE56HNOqnZ6DgEgLX7lGUEi6iGiWUyc7ysmMGetXPQUuTSPiKWUzAH5d8oFU4Tm\n0W3GoC1qqBbMs5X+eKAz7xRQ/VOAyEiLvyC6iZmgdzpTC3brz3WYlmWw8n/L/fYr\nvjNwHK23XwKBgAsU4kfScPgx5iWqcSlSnREBsLvFbRLkO/mKGIjn8VvS5wuyC+O0\nqvvLg5fdlmLTZzWROkh3g5hG7YCLsmlkS5BQ688C3d34nVDjb9BPIwEpFcz3rcyY\nWH8lVlAUnQ8XF8SzBbwTqPCATDueYux0YpH1V4WYrFwJGTxckBBCDd7xAoGBAMWV\nLW0i4vLjaUrtL6y8WbOLKDwObj/OllvSSJ8KeR0KsDIHbRDfL42mArTzBcPjF6GM\n/2slqbH1t3Jwsa7qOiOASmtbGCQWGC5phVysb4BN/d8czce1jBz3bctYmt+n7uf9\n/tdw/vwU+6XKgODb6IWBw2dYdvTzD318gouJWW4BAoGAXDDAbqFobHxg0PaJmtRZ\nEpiGVzmOVqCZONh5LU+zfhU3EyfJZ2RbMdZQZDuvZ6mQeixN9+09q9W30QDcd8xo\nDbB6pEPk3lWhb6qG8J/ncj1DU6HDPxgCxGdCSAZ9/5rcXozdm0GtwAmMvcQQ34n7\nEFSZVTHusy9FKijtIBs3zPY=\n-----END PRIVATE KEY-----\n', '2026-05-31 02:32:45');

--
-- Indexes for dumped tables
--

--
-- Indexes for table `audit_logs`
--
ALTER TABLE `audit_logs`
  ADD PRIMARY KEY (`id`),
  ADD KEY `user_id` (`user_id`);

--
-- Indexes for table `download_tokens`
--
ALTER TABLE `download_tokens`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `token` (`token`),
  ADD KEY `file_id` (`file_id`),
  ADD KEY `user_id` (`user_id`);

--
-- Indexes for table `files`
--
ALTER TABLE `files`
  ADD PRIMARY KEY (`id`),
  ADD KEY `uploader_id` (`uploader_id`);

--
-- Indexes for table `file_shares`
--
ALTER TABLE `file_shares`
  ADD PRIMARY KEY (`id`),
  ADD KEY `file_id` (`file_id`),
  ADD KEY `shared_by_id` (`shared_by_id`),
  ADD KEY `shared_with_id` (`shared_with_id`);

--
-- Indexes for table `users`
--
ALTER TABLE `users`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `username` (`username`),
  ADD UNIQUE KEY `email` (`email`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `audit_logs`
--
ALTER TABLE `audit_logs`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=114;

--
-- AUTO_INCREMENT for table `download_tokens`
--
ALTER TABLE `download_tokens`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=18;

--
-- AUTO_INCREMENT for table `files`
--
ALTER TABLE `files`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=13;

--
-- AUTO_INCREMENT for table `file_shares`
--
ALTER TABLE `file_shares`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=23;

--
-- AUTO_INCREMENT for table `users`
--
ALTER TABLE `users`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=32;

--
-- Constraints for dumped tables
--

--
-- Constraints for table `audit_logs`
--
ALTER TABLE `audit_logs`
  ADD CONSTRAINT `audit_logs_ibfk_1` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE SET NULL;

--
-- Constraints for table `download_tokens`
--
ALTER TABLE `download_tokens`
  ADD CONSTRAINT `download_tokens_ibfk_1` FOREIGN KEY (`file_id`) REFERENCES `files` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `download_tokens_ibfk_2` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `files`
--
ALTER TABLE `files`
  ADD CONSTRAINT `files_ibfk_1` FOREIGN KEY (`uploader_id`) REFERENCES `users` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `file_shares`
--
ALTER TABLE `file_shares`
  ADD CONSTRAINT `file_shares_ibfk_1` FOREIGN KEY (`file_id`) REFERENCES `files` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `file_shares_ibfk_2` FOREIGN KEY (`shared_by_id`) REFERENCES `users` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `file_shares_ibfk_3` FOREIGN KEY (`shared_with_id`) REFERENCES `users` (`id`) ON DELETE CASCADE;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
