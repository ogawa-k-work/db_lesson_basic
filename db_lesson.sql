-- Q1
CREATE TABLE departments (
    department_id INT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(20) NOT NULL,
    created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP
);

-- Q2
ALTER TABLE people ADD department_id INT UNSIGNED NULL AFTER email;

-- Q3
-- 追加する部署一覧(departments)
INSERT INTO departments (name) VALUES
('営業'),
('開発'),
('経理'),
('人事'),
('情報システム');
-- 追加する人の条件(people)
INSERT INTO people (name, email, department_id, age, gender) VALUES
('佐藤 健', 'sato@example.com', 1, 28, 1),      -- 営業・男
('鈴木 一郎', 'suzuki@example.com', 1, 35, 1),   -- 営業・男
('高橋 花子', 'takahashi@example.com', 1, 24, 2), -- 営業・女
('田中 太郎', 'tanaka@example.com', 2, 30, 1),   -- 開発・男
('伊藤 結衣', 'ito@example.com', 2, 27, 2),      -- 開発・女
('渡辺 裕太', 'watanabe@example.com', 2, 32, 1), -- 開発・男
('中村 美咲', 'nakamura@example.com', 2, 29, 2), -- 開発・女
('小林 直樹', 'kobayashi@example.com', 3, 40, 1), -- 経理・男
('加藤 陽子', 'kato@example.com', 4, 33, 2),     -- 人事・女
('吉田 拓海', 'yoshida@example.com', 5, 26, 1);   -- 情報システム・男
-- 追加する日報の条件(reports)
INSERT INTO reports (person_id, content) VALUES
(1, '本日は営業に3件回りました。新規案件の獲得に成功しました。'),
(2, '既存顧客へのフォローアップを実施。来期の予算について相談を受けました。'),
(3, '展示会の準備を進めました。パンフレットの構成案が完成しました。'),
(4, 'システムのバグ修正を行いました。テスト環境での動作は良好です。'),
(5, '新機能のフロントエンド実装を開始。Bootstrapでレイアウトを調整。'),
(6, 'データベースの最適化を実施。クエリの実行速度が10%向上しました。'),
(7, 'コードレビューに参加。他者の書いたコードから新しい知見を得ました。'),
(8, '経理ソフトの入力作業を行いました。今月の経費精算を完了しました。'),
(9, '採用面接のスケジュール調整。来週は3件の面接を予定しています。'),
(10, 'サーバーの保守点検を実施。特に異常は見当たりませんでした。');

-- Q4
UPDATE people SET department_id = 3 WHERE department_id IS NULL;

-- Q5
SELECT name, age FROM people WHERE gender = 1 ORDER BY age DESC;

-- Q6
このSQL文は、peopleテーブルの中から、department_idカラムの値が1であるレコードをすべて探し出し、
それらのname（名前）, email（メールアドレス）, age（年齢）の3つのカラムのデータを、created_at カラムの値が古い順（昇順）に並べて取得するものです。

-- Q7
SELECT name, age, gender FROM people WHERE (age BETWEEN 20 AND 29 AND gender = 2) OR (age BETWEEN 40 AND 49 AND gender = 1);

-- Q8
SELECT * FROM people WHERE department_id = 1 ORDER BY age ASC;

-- Q9
SELECT AVG(age) AS average_age FROM people WHERE department_id = 2 AND gender = 2;

-- Q10
SELECT 
    p.name AS '名前', 
    d.name AS '部署名', 
    r.content AS '日報内容'
FROM people p
INNER JOIN departments d ON p.department_id = d.department_id
INNER JOIN reports r ON p.person_id = r.person_id;

-- Q11
SELECT 
    p.name
FROM people p
LEFT JOIN reports r ON p.person_id = r.person_id
WHERE r.report_id IS NULL;
