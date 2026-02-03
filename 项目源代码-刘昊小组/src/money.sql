SET NAMES utf8mb4;
SET FOREIGN_KEY_CHECKS = 0;

-- Table structure for contact

DROP TABLE IF EXISTS contact;
DROP TABLE IF EXISTS contact;
CREATE TABLE contact (
                         id int(11) NOT NULL AUTO_INCREMENT COMMENT '联系人记录ID',
                         user_id int(11) NOT NULL COMMENT '当前用户ID（关联users表）',
                         contact_user_id int(11) NOT NULL COMMENT '被关联的联系人用户ID（关联users表）',
                         remark_name varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '联系人备注名',
                         created_at timestamp(0) NOT NULL DEFAULT CURRENT_TIMESTAMP(0) COMMENT '添加时间',
                         updated_at timestamp(0) NULL DEFAULT CURRENT_TIMESTAMP(0) ON UPDATE CURRENT_TIMESTAMP(0) COMMENT '更新时间',
                         contact_email varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL,
                         PRIMARY KEY (id) USING BTREE,
                         UNIQUE INDEX uk_user_contact(user_id, contact_user_id) USING BTREE,
                         INDEX fk_contact_target(contact_user_id) USING BTREE,
                         CONSTRAINT fk_contact_owner FOREIGN KEY (user_id) REFERENCES users (id) ON DELETE CASCADE ON UPDATE RESTRICT,
                         CONSTRAINT fk_contact_target FOREIGN KEY (contact_user_id) REFERENCES users (id) ON DELETE CASCADE ON UPDATE RESTRICT
) ENGINE = InnoDB AUTO_INCREMENT = 4 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci COMMENT = '用户联系人关系表' ROW_FORMAT = Dynamic;


-- Records of contact

INSERT INTO contact VALUES (1, 3, 1, '王五', '2025-07-17 09:08:54', '2025-07-17 12:05:49', 'test@example.com');
INSERT INTO contact VALUES (2, 3, 4, '刘其', '2025-07-17 10:15:09', '2025-07-17 10:53:00', '1234@qq.com');
INSERT INTO contact VALUES (3, 3, 5, '张伟', '2025-07-17 10:15:09', '2025-07-17 10:55:51', '12345@qq.com');

-- Table structure for refund_records

DROP TABLE IF EXISTS refund_records;
CREATE TABLE refund_records  (
                                 id int(11) NOT NULL AUTO_INCREMENT,
                                 user_id int(11) NOT NULL,
                                 amount decimal(10, 2) NOT NULL,
                                 method varchar(50) CHARACTER SET utf8 COLLATE utf8_general_ci NOT NULL,
                                 status varchar(20) CHARACTER SET utf8 COLLATE utf8_general_ci NOT NULL,
                                 create_time datetime(0) NOT NULL,
                                 complete_time datetime(0) NULL DEFAULT NULL,
                                 PRIMARY KEY (id) USING BTREE,
                                 INDEX user_id(user_id) USING BTREE,
                                 CONSTRAINT refund_records_ibfk_1 FOREIGN KEY (user_id) REFERENCES users (id) ON DELETE RESTRICT ON UPDATE RESTRICT
) ENGINE = InnoDB AUTO_INCREMENT = 9 CHARACTER SET = utf8 COLLATE = utf8_general_ci ROW_FORMAT = Dynamic;

-- Records of refund_records

INSERT INTO refund_records VALUES (1, 3, 100.00, 'wechat', 'COMPLETED', '2025-07-18 07:15:12', NULL);
INSERT INTO refund_records VALUES (2, 3, 1000.00, 'wechat', 'COMPLETED', '2025-07-18 07:21:50', NULL);
INSERT INTO refund_records VALUES (3, 3, 100.00, 'wechat', 'COMPLETED', '2025-07-18 07:26:23', NULL);
INSERT INTO refund_records VALUES (4, 3, 100.00, 'wechat', 'COMPLETED', '2025-07-18 07:27:34', NULL);
INSERT INTO refund_records VALUES (5, 3, 200.00, 'wechat', 'COMPLETED', '2025-07-18 07:29:29', NULL);
INSERT INTO refund_records VALUES (6, 3, 100.00, 'applepay', 'COMPLETED', '2025-07-18 07:30:28', NULL);
INSERT INTO refund_records VALUES (7, 3, 1000.00, 'alipay', 'COMPLETED', '2025-07-18 07:31:40', NULL);
INSERT INTO refund_records VALUES (8, 3, 100.00, 'wechat', 'COMPLETED', '2025-07-18 07:37:16', NULL);

-- Table structure for request

DROP TABLE IF EXISTS request;
CREATE TABLE request  (
                          id int(11) NOT NULL AUTO_INCREMENT,
                          requester_id int(11) NOT NULL,
                          target_user_id int(11) NOT NULL,
                          amount decimal(10, 2) NOT NULL,
                          description varchar(255) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL,
                          status enum('PENDING','ACCEPTED','REJECTED') CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT 'PENDING',
                          created_at timestamp(0) NOT NULL DEFAULT CURRENT_TIMESTAMP(0),
                          updated_at timestamp(0) NOT NULL DEFAULT CURRENT_TIMESTAMP(0) ON UPDATE CURRENT_TIMESTAMP(0),
                          PRIMARY KEY (id) USING BTREE,
                          INDEX requester_id(requester_id) USING BTREE,
                          INDEX target_user_id(target_user_id) USING BTREE,
                          CONSTRAINT request_ibfk_1 FOREIGN KEY (requester_id) REFERENCES users (id) ON DELETE RESTRICT ON UPDATE RESTRICT,
                          CONSTRAINT request_ibfk_2 FOREIGN KEY (target_user_id) REFERENCES users (id) ON DELETE RESTRICT ON UPDATE RESTRICT
) ENGINE = InnoDB AUTO_INCREMENT = 6 CHARACTER SET = utf8 COLLATE = utf8_general_ci ROW_FORMAT = Dynamic;

-- Records of request

INSERT INTO request VALUES (1, 3, 1, 20.00, '请求打款', 'PENDING', '2025-07-18 13:09:10', '2025-07-18 13:09:10');
INSERT INTO request VALUES (2, 3, 1, 500.00, '请求打款', 'PENDING', '2025-07-18 13:09:27', '2025-07-18 13:09:27');
INSERT INTO request VALUES (3, 3, 1, 1.00, '请求打款', 'PENDING', '2025-07-18 14:48:19', '2025-07-18 14:48:19');
INSERT INTO request VALUES (4, 3, 1, 500.00, '请求打款', 'PENDING', '2025-07-18 15:17:38', '2025-07-18 15:17:38');
INSERT INTO request VALUES (5, 3, 1, 10.00, '请求打款', 'PENDING', '2025-07-18 15:36:45', '2025-07-18 15:36:45');

-- Table structure for transactions

DROP TABLE IF EXISTS transactions;
CREATE TABLE transactions  (
                               id int(11) NOT NULL AUTO_INCREMENT,
                               user_id int(11) NOT NULL,
                               amount decimal(10, 2) NOT NULL,
                               type enum('INCOME','EXPENSE','TRANSFER') CHARACTER SET utf8 COLLATE utf8_general_ci NOT NULL,
                               description varchar(255) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL,
                               transaction_date timestamp(0) NOT NULL DEFAULT CURRENT_TIMESTAMP(0),
                               serial_number varchar(20) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL,
                               transaction_id varchar(20) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL,
                               sender_id int(11) NULL DEFAULT NULL,
                               receiver_id int(11) NULL DEFAULT NULL,
                               PRIMARY KEY (id) USING BTREE,
                               INDEX user_id(user_id) USING BTREE,
                               CONSTRAINT transactions_ibfk_1 FOREIGN KEY (user_id) REFERENCES users (id) ON DELETE RESTRICT ON UPDATE RESTRICT
) ENGINE = InnoDB AUTO_INCREMENT = 17 CHARACTER SET = utf8 COLLATE = utf8_general_ci ROW_FORMAT = Dynamic;

-- Records of transactions

INSERT INTO transactions VALUES (5, 3, 500.00, 'EXPENSE', '用户转账支出', '2025-07-18 03:02:34', NULL, NULL, NULL, 1);
INSERT INTO transactions VALUES (6, 3, 200.00, 'EXPENSE', '用户转账支出', '2025-07-18 03:06:18', NULL, NULL, NULL, 1);
INSERT INTO transactions VALUES (14, 3, 13.20, 'EXPENSE', '用户转账支出', '2025-07-18 05:59:57', NULL, NULL, NULL, 4);
INSERT INTO transactions VALUES (15, 3, 10.00, 'EXPENSE', '用户转账支出', '2025-07-18 07:17:26', NULL, NULL, NULL, 1);
INSERT INTO transactions VALUES (16, 3, 500.00, 'EXPENSE', '用户转账支出', '2025-07-18 07:36:34', NULL, NULL, NULL, 1);

-- Table structure for transfer

DROP TABLE IF EXISTS transfer;
CREATE TABLE transfer  (
                           id int(11) NOT NULL AUTO_INCREMENT,
                           sender_id int(11) NOT NULL COMMENT '付款人ID',
                           receiver_id int(11) NOT NULL COMMENT '收款人ID',
                           amount decimal(10, 2) NOT NULL COMMENT '转账金额',
                           remark varchar(255) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '备注',
                           transfer_time timestamp(0) NOT NULL DEFAULT CURRENT_TIMESTAMP(0) COMMENT '转账时间',
                           PRIMARY KEY (id) USING BTREE,
                           INDEX sender_id(sender_id) USING BTREE,
                           INDEX receiver_id(receiver_id) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 1 CHARACTER SET = utf8 COLLATE = utf8_general_ci ROW_FORMAT = Dynamic;

-- Records of transfer

-- Table structure for users

DROP TABLE IF EXISTS users;
CREATE TABLE users  (
                        id int(11) NOT NULL AUTO_INCREMENT,
                        email varchar(255) CHARACTER SET utf8 COLLATE utf8_general_ci NOT NULL,
                        password varchar(255) CHARACTER SET utf8 COLLATE utf8_general_ci NOT NULL,
                        created_at timestamp(0) NOT NULL DEFAULT CURRENT_TIMESTAMP(0),
                        updated_at timestamp(0) NOT NULL DEFAULT CURRENT_TIMESTAMP(0) ON UPDATE CURRENT_TIMESTAMP(0),
                        phone_number varchar(20) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL,
                        avatar_url varchar(255) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL,
                        balance decimal(10, 0) NULL DEFAULT NULL,
                        username varchar(255) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL,
                        role enum('user','admin') CHARACTER SET utf8 COLLATE utf8_general_ci NOT NULL DEFAULT 'user',
                        pay_password varchar(255) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL,
                        PRIMARY KEY (id) USING BTREE,
                        UNIQUE INDEX email(email) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 7 CHARACTER SET = utf8 COLLATE = utf8_general_ci ROW_FORMAT = Dynamic;

CREATE TABLE contacts (
                          id INT PRIMARY KEY AUTO_INCREMENT,
                          user_id INT NOT NULL, -- 所属用户ID（外键关联users表）
                          contact_user_id INT NOT NULL, -- 联系人用户ID（外键关联users表）
                          remark_name VARCHAR(50), -- 备注名称
                          contact_email VARCHAR(100) NOT NULL, -- 联系人邮箱
                          FOREIGN KEY (user_id) REFERENCES users(id),
                          FOREIGN KEY (contact_user_id) REFERENCES users(id),
                          UNIQUE KEY (user_id, contact_user_id) -- 避免重复添加同一联系人
);

-- Records of users

INSERT INTO users VALUES (1, 'test@example.com', '123456', '2025-07-16 16:13:35', '2025-07-18 15:36:33', NULL, NULL, 500, '王五', 'user', NULL);
INSERT INTO users VALUES (2, 'user@example.com', 'password', '2025-07-16 16:13:35', '2025-07-18 10:31:06', NULL, NULL, 9646, '李四', 'user', NULL);
INSERT INTO users VALUES (3, '123@qq.com', '123', '2025-07-16 16:23:52', '2025-07-18 15:37:42', NULL, NULL, 6719, '张三', 'user', NULL);
INSERT INTO users VALUES (4, '1234@qq.com', '123', '2025-07-17 07:56:43', '2025-07-18 13:59:57', NULL, NULL, 13, '刘其', 'user', NULL);
INSERT INTO users VALUES (5, '12345@qq.com', '123', '2025-07-17 08:43:58', '2025-07-18 11:12:08', NULL, NULL, 10, '张伟', 'user', NULL);
INSERT INTO users VALUES (6, '1111@qq.com', '123', '2025-07-18 15:36:15', '2025-07-18 15:36:15', NULL, NULL, 0, NULL, 'user', NULL);

SET FOREIGN_KEY_CHECKS = 1;