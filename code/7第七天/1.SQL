-- (1) 查询所有学生的基本信息、所有课程的基本信息和所有学生的成绩信息（用三条sql语句）
-- 查询所有学生的基本信息
select * from student;
-- 查询所有课程的基本信息
select * from kc;
-- 查询所有学生的成绩信息
select * from sc;

-- (2) 查询所有学生的学号、姓名、性别和出生日期
select sid, sname, ssex, sbirth from student;

-- (3) 查询所有课程的课程名称
select kname from kc;

-- (4) 查询前10门课程的课号及课程名称
select kid, kname from kc limit 10;

-- (5) 查询所有学生的姓名及年龄
-- 假设当前年份为2025，计算年龄
select sname, timestampdiff(year, sbirth, '2025-01-01') as age 
from student;

-- (6) 查询年龄大于18岁的女生的学号和姓名
-- 假设当前年份为2025，计算年龄
select sid, sname 
from student 
where ssex = '女' and timestampdiff(year, sbirth, '2025-01-01') > 18;

-- (7) 查询所有男生的信息
select * from student where ssex = '男';

-- (8) 查询所有任课教师的姓名（tname）和所在系别（这里假设没有tdept字段，用yid代替）
select tname, yid from teacher;

-- (9) 查询“电子商务”专业的学生姓名、性别和出生日期
-- 假设专业表中有“电子商务”专业，且学生表和专业表通过班级表关联
select s.sname, s.ssex, s.sbirth 
from student s
join class c on s.cid = c.cid
join zhuanye z on c.yid = z.yid
where z.zyname = '电子商务';

-- (10) 查询student表中的所有系名
-- 假设系名在xy表中，通过class表和xy表关联
select distinct xy.yname 
from student s
join class c on s.cid = c.cid
join xy on c.yid = xy.yid;

-- (11) 查询“c01”课程的开课学期
-- 假设授课表tc中有课程号和开课学期字段
select tcxq 
from tc 
where kid = 'c001';

-- (12) 查询成绩在80～90分之间的学生学号及课号
select sid, kid 
from sc 
where score >= 80 and score <= 90;

-- (13) 查询在1970年1月1日之前出生的男教师信息
select * 
from teacher 
where tsex = '男' and tbirth < '1970-01-01';

-- (14) 输出有成绩的学生学号
select distinct sid from sc;

-- (15) 查询所有姓“刘”的学生信息
select * from student where sname like '刘%';

-- (16) 查询生源地不是山东省的学生信息
select * from student where saddress not like '%山东%';

-- (17) 查询成绩为79分、89分或99分的记录
select * from sc where score in (79, 89, 99);

-- (18) 查询名字中第二个字是“小”字的男生的学生姓名和地址
select sname, saddress 
from student 
where ssex = '男' and sname like '_小%';

-- (20) 查询名称以“计算机”开头的课程名称
select kname from kc where kname like '计算机%';

-- (20) 查询计算机工程系和软件工程系的学生信息
-- 假设系名在xy表中，通过class表和xy表关联
select s.* 
from student s
join class c on s.cid = c.cid
join xy on c.yid = xy.yid
where xy.yname in ('计算机工程系', '软件工程系');



四、思考题
-- 1、like的通配符有哪些？分别代表什么含义？

%： 0 个、1 个或多个字符。
_：任意单个字符。
[字符集合]：代表字符集合中的任意一个字符。
[^字符集合]：不在字符集合中的任意一个字符。

-- 2、知道学生的出生日期，如何求出其年龄？

计算年份差

-- 3、is能用“=”来代替吗？

除了判断空值时,其他情况都可以用=代替

-- 4、关键字all和distinct有什么不同的含义？

all表示选取所有行，包括重复行
distinct表示选取唯一的行，去除重复行

-- 四、实验总结：
-- 1、收获

重新熟悉了一遍


-- 2、存在的问题

忘单词了