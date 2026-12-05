-- phpMyAdmin SQL Dump
-- version 5.1.1
-- https://www.phpmyadmin.net/
--
-- Host: localhost
-- Generation Time: Dec 05, 2026 at 11:30 AM
-- Server version: 10.4.21-MariaDB
-- PHP Version: 7.3.33

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `app_db`
--

-- --------------------------------------------------------

--
-- Table structure for table `assets`
--

CREATE TABLE `assets` (
  `id` bigint(20) NOT NULL,
  `asset_type_id` int(11) DEFAULT NULL,
  `asset_name` varchar(30) DEFAULT NULL,
  `asset_tech_specification` text DEFAULT NULL,
  `asset_purchased_date` date DEFAULT NULL,
  `asset_service_date` date DEFAULT NULL,
  `asset_oem_serial_no` varchar(20) DEFAULT NULL,
  `asset_tag_id` varchar(30) NOT NULL,
  `asset_price` float DEFAULT NULL,
  `asset_decomissioned` enum('Y','N') NOT NULL DEFAULT 'N',
  `asset_decomissioned_date` date DEFAULT NULL,
  `asset_added_by` bigint(20) DEFAULT NULL,
  `asset_updated_by` bigint(20) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

-- --------------------------------------------------------

--
-- Table structure for table `ci_sessions`
--

CREATE TABLE `ci_sessions` (
  `id` varchar(40) NOT NULL,
  `ip_address` varchar(45) NOT NULL,
  `timestamp` int(10) UNSIGNED NOT NULL DEFAULT 0,
  `data` blob NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

-- --------------------------------------------------------

--
-- Table structure for table `contents`
--

CREATE TABLE `contents` (
  `id` bigint(20) NOT NULL,
  `content_type` enum('page','post','review','comment','news','notice','policy') NOT NULL DEFAULT 'page' COMMENT 'page,post,review,comment',
  `content_title` text DEFAULT NULL,
  `content_slug` text DEFAULT NULL,
  `content_text` longtext DEFAULT NULL,
  `content_meta_keywords` text DEFAULT NULL,
  `content_meta_description` text DEFAULT NULL,
  `content_meta_author` text DEFAULT NULL,
  `content_display_from_date` date DEFAULT NULL,
  `content_display_to_date` date DEFAULT NULL,
  `content_created_by` bigint(20) DEFAULT NULL,
  `content_created_on` datetime NOT NULL DEFAULT current_timestamp(),
  `content_updated_by` bigint(20) DEFAULT NULL,
  `content_updated_on` datetime DEFAULT NULL,
  `content_status` enum('Y','N') NOT NULL DEFAULT 'Y',
  `content_archived` enum('Y','N') NOT NULL DEFAULT 'N'
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

-- --------------------------------------------------------

--
-- Table structure for table `holidays`
--

CREATE TABLE `holidays` (
  `id` bigint(20) NOT NULL,
  `holiday_date` date DEFAULT NULL,
  `holiday_type` char(1) DEFAULT 'C',
  `holiday_description` varchar(200) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

-- --------------------------------------------------------

--
-- Table structure for table `leave_applications`
--

CREATE TABLE `leave_applications` (
  `id` bigint(20) NOT NULL,
  `leave_req_id` varchar(20) DEFAULT NULL,
  `user_id` bigint(20) NOT NULL,
  `leave_type` enum('CL','PL','OL','SL','CO') DEFAULT NULL,
  `leave_reason_id` bigint(11) DEFAULT NULL,
  `leave_reason` varchar(100) DEFAULT NULL,
  `leave_from_date` date DEFAULT NULL,
  `leave_to_date` date NOT NULL,
  `leave_term` enum('F','H','FD','HD1','HD2') DEFAULT 'F',
  `applied_for_days_count` float DEFAULT NULL,
  `approved_for_days_count` float DEFAULT NULL,
  `excluded_days` text DEFAULT NULL,
  `leave_status` char(1) DEFAULT NULL,
  `leave_created_on` datetime DEFAULT NULL,
  `supervisor_approver_id` bigint(20) DEFAULT NULL,
  `supervisor_approver_status` char(1) DEFAULT NULL,
  `supervisor_approver_comment` varchar(50) DEFAULT NULL,
  `supervisor_approver_datetime` datetime DEFAULT NULL,
  `director_approver_id` bigint(20) DEFAULT NULL,
  `director_approver_status` char(1) NOT NULL,
  `director_approver_comment` varchar(50) DEFAULT NULL,
  `director_approver_datetime` datetime DEFAULT NULL,
  `hr_approver_id` bigint(20) DEFAULT NULL,
  `hr_approver_status` char(1) NOT NULL,
  `hr_approver_comment` varchar(50) DEFAULT NULL,
  `hr_approver_datetime` datetime DEFAULT NULL,
  `cancel_requested` enum('N','Y') DEFAULT 'N',
  `cancel_requested_by` bigint(20) DEFAULT NULL,
  `cancel_request_reason` varchar(50) DEFAULT NULL,
  `cancel_request_datetime` datetime DEFAULT NULL,
  `cancelled_by` bigint(20) DEFAULT NULL,
  `cancellation_reason` varchar(50) DEFAULT NULL,
  `cancellation_datetime` datetime DEFAULT NULL,
  `on_apply_cl_bal` float(10,2) DEFAULT NULL,
  `on_apply_pl_bal` float(10,2) DEFAULT NULL,
  `on_apply_ol_bal` float(10,2) DEFAULT NULL,
  `on_apply_sl_bal` float(10,2) DEFAULT NULL,
  `on_apply_co_bal` float(10,2) DEFAULT NULL,
  `debited_cl` float(10,2) DEFAULT NULL,
  `debited_pl` float(10,2) DEFAULT NULL,
  `debited_ol` float(10,2) DEFAULT NULL,
  `debited_sl` float(10,2) DEFAULT NULL,
  `debited_co` float(10,2) DEFAULT NULL,
  `credited_cl` float(10,2) DEFAULT NULL,
  `credited_pl` float(10,2) DEFAULT NULL,
  `credited_ol` float(10,2) DEFAULT NULL,
  `credited_sl` float(10,2) DEFAULT NULL,
  `credited_co` float(10,2) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

-- --------------------------------------------------------

--
-- Table structure for table `projects`
--

CREATE TABLE `projects` (
  `id` bigint(20) NOT NULL,
  `project_number` varchar(30) DEFAULT NULL,
  `project_name` varchar(100) NOT NULL,
  `project_desc` varchar(300) NOT NULL,
  `project_status` enum('Y','N') NOT NULL DEFAULT 'Y',
  `project_start_date` date DEFAULT NULL,
  `project_end_date` date DEFAULT NULL,
  `created_on` datetime DEFAULT NULL,
  `updated_on` datetime DEFAULT NULL,
  `created_by` bigint(20) DEFAULT NULL,
  `updated_by` bigint(20) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

-- --------------------------------------------------------

--
-- Table structure for table `project_tasks`
--

CREATE TABLE `project_tasks` (
  `id` bigint(20) NOT NULL,
  `task_name` varchar(60) DEFAULT NULL,
  `task_parent_id` int(11) DEFAULT NULL,
  `task_status` enum('Y','N') DEFAULT 'Y'
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

-- --------------------------------------------------------

--
-- Table structure for table `site_meta`
--

CREATE TABLE `site_meta` (
  `id` bigint(20) NOT NULL,
  `meta_type` enum('city','state','country','employment_type','leave_type','family_relationship','asset_type','company','department','designation','degree','institute','qualification','specialization','cms_type','event_type','security_question','site_config','workspace_solution','work_location','work_zone','bank','leave_reason') NOT NULL,
  `meta_sub_type` varchar(32) DEFAULT NULL,
  `meta_key` varchar(64) DEFAULT NULL,
  `meta_value` varchar(100) DEFAULT NULL,
  `meta_code` varchar(12) DEFAULT NULL,
  `meta_created_by` bigint(20) DEFAULT NULL,
  `meta_created_on` datetime DEFAULT current_timestamp(),
  `meta_updated_by` bigint(20) DEFAULT NULL,
  `meta_updated_on` datetime DEFAULT NULL,
  `meta_status` enum('Y','N') DEFAULT 'Y'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

-- --------------------------------------------------------

--
-- Table structure for table `site_settings`
--

CREATE TABLE `site_settings` (
  `id` bigint(20) NOT NULL,
  `settings_key` varchar(255) DEFAULT NULL,
  `settings_value` text DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

-- --------------------------------------------------------

--
-- Table structure for table `srbac_roles`
--

CREATE TABLE `srbac_roles` (
  `id` bigint(20) NOT NULL,
  `role_code` varchar(30) DEFAULT NULL,
  `role_name` varchar(60) DEFAULT NULL,
  `role_permissions` text DEFAULT NULL,
  `role_status` enum('Y','N') DEFAULT 'Y'
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

-- --------------------------------------------------------

--
-- Table structure for table `timesheet`
--

CREATE TABLE `timesheet` (
  `id` bigint(20) NOT NULL,
  `timesheet_date` date DEFAULT NULL,
  `project_id` bigint(20) NOT NULL,
  `task_id` bigint(20) DEFAULT NULL,
  `timesheet_hours` float(3,2) DEFAULT NULL,
  `timesheet_description` varchar(200) DEFAULT NULL,
  `timesheet_created_by` bigint(20) NOT NULL,
  `timesheet_updated_by` bigint(20) NOT NULL,
  `timesheet_reviewed_by` bigint(20) NOT NULL,
  `timesheet_review_status` enum('P','A','R') DEFAULT 'P',
  `timesheet_reviewed_on` datetime DEFAULT NULL,
  `timesheet_status` enum('Y','N') NOT NULL DEFAULT 'Y',
  `timesheet_created_on` datetime DEFAULT current_timestamp(),
  `timesheet_updated_on` datetime DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

-- --------------------------------------------------------

--
-- Table structure for table `uploads`
--

CREATE TABLE `uploads` (
  `id` bigint(20) NOT NULL,
  `upload_related_to` varchar(50) DEFAULT NULL COMMENT 'related to user, album, product etc',
  `upload_related_to_id` bigint(20) DEFAULT NULL COMMENT 'user id, album id, product id etc primary key',
  `upload_file_type_name` varchar(50) DEFAULT NULL COMMENT 'user_dp, album_img, product_img',
  `upload_file_name` varchar(254) DEFAULT NULL,
  `upload_file_binary_obj` blob DEFAULT NULL,
  `upload_text_1` text DEFAULT NULL,
  `upload_text_2` text DEFAULT NULL,
  `upload_text_3` text DEFAULT NULL,
  `upload_mime_type` varchar(100) DEFAULT NULL,
  `upload_by_user_id` bigint(20) DEFAULT NULL,
  `upload_is_featured` enum('Y','N') NOT NULL DEFAULT 'N',
  `upload_status` enum('Y','N') NOT NULL DEFAULT 'Y',
  `upload_datetime` datetime DEFAULT current_timestamp(),
  `upload_is_verified` char(1) DEFAULT 'N',
  `upload_verified_by` bigint(20) DEFAULT NULL,
  `upload_verified_on` datetime DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

-- --------------------------------------------------------

--
-- Table structure for table `users`
--

CREATE TABLE `users` (
  `id` bigint(20) NOT NULL,
  `user_email` varchar(254) NOT NULL,
  `user_password` char(128) NOT NULL,
  `user_full_name` varchar(32) DEFAULT NULL,
  `user_role` int(2) DEFAULT NULL,
  `user_type` enum('S','U') DEFAULT 'U' COMMENT 'S=System Defined, U=User Defined Real User',
  `user_uid` varchar(10) DEFAULT NULL,
  `user_phone` varchar(15) DEFAULT NULL,
  `user_created_on` timestamp NULL DEFAULT current_timestamp(),
  `user_reset_password_key` char(128) DEFAULT NULL,
  `user_activation_key` char(128) DEFAULT NULL,
  `user_created_by` bigint(20) DEFAULT NULL,
  `user_status` enum('Y','N','A') DEFAULT 'N' COMMENT 'Y=Active, N=Inactive, A=Archived',
  `user_login_date_time` datetime DEFAULT NULL,
  `password_updated_on` datetime DEFAULT NULL,
  `user_status_updated_by` bigint(20) DEFAULT NULL,
  `user_status_updated_on` datetime DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

-- --------------------------------------------------------

--
-- Table structure for table `user_academics`
--

CREATE TABLE `user_academics` (
  `id` bigint(20) NOT NULL,
  `user_id` bigint(20) DEFAULT NULL,
  `academic_degree` bigint(20) DEFAULT NULL,
  `academic_from_year` year(4) DEFAULT NULL,
  `academic_to_year` year(4) DEFAULT NULL,
  `academic_institute` bigint(20) DEFAULT NULL,
  `academic_marks_percentage` float(4,2) DEFAULT NULL,
  `academic_specialization` bigint(20) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

-- --------------------------------------------------------

--
-- Table structure for table `user_addresses`
--

CREATE TABLE `user_addresses` (
  `id` bigint(20) NOT NULL,
  `user_id` bigint(20) DEFAULT NULL,
  `address_type` enum('S','B','W','C','P','H') DEFAULT 'W',
  `shipping_address_type` enum('H','W') DEFAULT NULL,
  `name` varchar(50) DEFAULT NULL,
  `phone1` varchar(15) DEFAULT NULL,
  `locality` varchar(100) DEFAULT NULL,
  `address` varchar(200) DEFAULT NULL,
  `city` bigint(20) DEFAULT NULL,
  `state` bigint(20) DEFAULT NULL,
  `zip` varchar(10) DEFAULT NULL,
  `country` varchar(20) DEFAULT NULL,
  `landmark` varchar(100) DEFAULT NULL,
  `phone2` varchar(15) DEFAULT NULL,
  `address_verification_status` enum('P','V','C') NOT NULL DEFAULT 'P'
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

-- --------------------------------------------------------

--
-- Table structure for table `user_bank_account`
--

CREATE TABLE `user_bank_account` (
  `id` bigint(20) NOT NULL,
  `user_id` bigint(20) DEFAULT NULL,
  `account_uses` enum('SAL','REI') DEFAULT NULL,
  `account_type` enum('SB','SA','CU','RE') DEFAULT 'SB',
  `bank_id` int(11) DEFAULT NULL,
  `bank_account_no` varchar(16) DEFAULT NULL,
  `ifsc_code` varchar(15) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

-- --------------------------------------------------------

--
-- Table structure for table `user_emergency_contacts`
--

CREATE TABLE `user_emergency_contacts` (
  `id` bigint(20) NOT NULL,
  `user_id` bigint(20) DEFAULT NULL,
  `contact_person_name` varchar(60) DEFAULT NULL,
  `contact_person_address` varchar(300) DEFAULT NULL,
  `relationship_with_contact` bigint(20) DEFAULT NULL,
  `contact_person_phone1` varchar(15) DEFAULT NULL,
  `contact_person_phone2` varchar(12) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

-- --------------------------------------------------------

--
-- Table structure for table `user_meta`
--

CREATE TABLE `user_meta` (
  `id` bigint(20) NOT NULL,
  `user_id` bigint(20) DEFAULT NULL,
  `user_email2` varchar(255) DEFAULT NULL,
  `user_gender` char(1) DEFAULT NULL,
  `user_department` bigint(20) DEFAULT NULL,
  `user_designation` bigint(20) DEFAULT NULL,
  `user_bio` text DEFAULT NULL,
  `user_dob` date DEFAULT NULL,
  `user_blood_group` varchar(4) DEFAULT NULL,
  `user_doj` date DEFAULT NULL,
  `user_employment_type` bigint(20) DEFAULT NULL,
  `user_work_base_location_id` bigint(20) DEFAULT NULL,
  `user_workspace_solution_type` bigint(20) DEFAULT NULL,
  `user_work_deputation_loc_id` bigint(20) DEFAULT NULL,
  `user_work_zone_id` bigint(20) DEFAULT NULL,
  `user_dor` date DEFAULT NULL,
  `user_phone2` varchar(15) DEFAULT NULL,
  `user_pan_no` varchar(10) DEFAULT NULL,
  `user_uan_no` varchar(16) DEFAULT NULL,
  `user_supervisor_id` bigint(20) DEFAULT NULL,
  `user_hr_approver_id` bigint(20) DEFAULT NULL,
  `user_director_approver_id` bigint(20) DEFAULT NULL,
  `user_finance_approver_id` bigint(20) DEFAULT NULL,
  `user_approver_updated_on` datetime DEFAULT NULL,
  `user_approver_updated_by` bigint(20) DEFAULT NULL,
  `cl` float(10,2) DEFAULT NULL,
  `sl` float(10,2) DEFAULT NULL,
  `pl` float(10,2) DEFAULT NULL,
  `ol` float(10,2) DEFAULT NULL,
  `co` float(10,2) DEFAULT NULL,
  `spl` float(10,2) DEFAULT NULL,
  `leave_balance_updated_on` datetime DEFAULT NULL,
  `leave_balance_updated_by` bigint(20) DEFAULT NULL,
  `leave_balance_bulk_updated_on` datetime DEFAULT NULL,
  `leave_balance_bulk_updated_by` bigint(20) DEFAULT NULL,
  `ol_updated_by_cron_on` datetime DEFAULT NULL,
  `cl_updated_by_cron_on` datetime DEFAULT NULL,
  `pl_updated_by_cron_on` datetime DEFAULT NULL,
  `user_meta_updated_on` datetime DEFAULT NULL,
  `user_meta_updated_by` bigint(20) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

-- --------------------------------------------------------

--
-- Table structure for table `user_work_exp`
--

CREATE TABLE `user_work_exp` (
  `id` bigint(20) NOT NULL,
  `user_id` bigint(20) DEFAULT NULL,
  `company_id` bigint(20) DEFAULT NULL,
  `job_location_id` bigint(20) DEFAULT NULL,
  `from_date` date DEFAULT NULL,
  `to_date` date DEFAULT NULL,
  `designation_id` bigint(20) DEFAULT NULL,
  `job_description` text DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

--
-- Indexes for dumped tables
--

--
-- Indexes for table `assets`
--
ALTER TABLE `assets`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `asset_tag_id` (`asset_tag_id`),
  ADD UNIQUE KEY `asset_oem_serial_no` (`asset_oem_serial_no`);

--
-- Indexes for table `ci_sessions`
--
ALTER TABLE `ci_sessions`
  ADD PRIMARY KEY (`id`),
  ADD KEY `ci_sessions_timestamp` (`timestamp`);

--
-- Indexes for table `contents`
--
ALTER TABLE `contents`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `holidays`
--
ALTER TABLE `holidays`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `leave_applications`
--
ALTER TABLE `leave_applications`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `projects`
--
ALTER TABLE `projects`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `project_name` (`project_name`);

--
-- Indexes for table `project_tasks`
--
ALTER TABLE `project_tasks`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `task_name` (`task_name`);

--
-- Indexes for table `site_meta`
--
ALTER TABLE `site_meta`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `site_settings`
--
ALTER TABLE `site_settings`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `srbac_roles`
--
ALTER TABLE `srbac_roles`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `role_name` (`role_name`),
  ADD UNIQUE KEY `role_code` (`role_code`(1));

--
-- Indexes for table `timesheet`
--
ALTER TABLE `timesheet`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `uploads`
--
ALTER TABLE `uploads`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `users`
--
ALTER TABLE `users`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `user_email` (`user_email`);

--
-- Indexes for table `user_academics`
--
ALTER TABLE `user_academics`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `user_addresses`
--
ALTER TABLE `user_addresses`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `user_bank_account`
--
ALTER TABLE `user_bank_account`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `user_emergency_contacts`
--
ALTER TABLE `user_emergency_contacts`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `user_meta`
--
ALTER TABLE `user_meta`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `user_work_exp`
--
ALTER TABLE `user_work_exp`
  ADD PRIMARY KEY (`id`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `assets`
--
ALTER TABLE `assets`
  MODIFY `id` bigint(20) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `contents`
--
ALTER TABLE `contents`
  MODIFY `id` bigint(20) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `holidays`
--
ALTER TABLE `holidays`
  MODIFY `id` bigint(20) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `leave_applications`
--
ALTER TABLE `leave_applications`
  MODIFY `id` bigint(20) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `projects`
--
ALTER TABLE `projects`
  MODIFY `id` bigint(20) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `project_tasks`
--
ALTER TABLE `project_tasks`
  MODIFY `id` bigint(20) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `site_meta`
--
ALTER TABLE `site_meta`
  MODIFY `id` bigint(20) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `site_settings`
--
ALTER TABLE `site_settings`
  MODIFY `id` bigint(20) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `srbac_roles`
--
ALTER TABLE `srbac_roles`
  MODIFY `id` bigint(20) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `timesheet`
--
ALTER TABLE `timesheet`
  MODIFY `id` bigint(20) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `uploads`
--
ALTER TABLE `uploads`
  MODIFY `id` bigint(20) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `users`
--
ALTER TABLE `users`
  MODIFY `id` bigint(20) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `user_academics`
--
ALTER TABLE `user_academics`
  MODIFY `id` bigint(20) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `user_addresses`
--
ALTER TABLE `user_addresses`
  MODIFY `id` bigint(20) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `user_bank_account`
--
ALTER TABLE `user_bank_account`
  MODIFY `id` bigint(20) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `user_emergency_contacts`
--
ALTER TABLE `user_emergency_contacts`
  MODIFY `id` bigint(20) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `user_meta`
--
ALTER TABLE `user_meta`
  MODIFY `id` bigint(20) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `user_work_exp`
--
ALTER TABLE `user_work_exp`
  MODIFY `id` bigint(20) NOT NULL AUTO_INCREMENT;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
