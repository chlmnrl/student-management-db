
DO $$
BEGIN

    IF NOT EXISTS (
        SELECT 1
        FROM information_schema.tables
        WHERE table_schema = 'public'
        AND table_name = 'students'
    ) THEN
        RAISE EXCEPTION 'FAIL: students table is missing';
    END IF;


    IF NOT EXISTS (
        SELECT 1
        FROM information_schema.tables
        WHERE table_schema = 'public'
        AND table_name = 'courses'
    ) THEN
        RAISE EXCEPTION 'FAIL: courses table is missing';
    END IF;


    IF NOT EXISTS (
        SELECT 1
        FROM information_schema.tables
        WHERE table_schema = 'public'
        AND table_name = 'enrollments'
    ) THEN
        RAISE EXCEPTION 'FAIL: enrollments table is missing';
    END IF;


    IF NOT EXISTS (
        SELECT 1
        FROM information_schema.columns
        WHERE table_schema = 'public'
        AND table_name = 'students'
        AND column_name = 'middle_name'
    ) THEN
        RAISE EXCEPTION 'FAIL: email column is missing';
    END IF;


    IF NOT EXISTS (
        SELECT 1
        FROM information_schema.table_constraints
        WHERE table_schema = 'public'
        AND table_name = 'enrollments'
        AND constraint_name = 'fk_student'
        AND constraint_type = 'FOREIGN KEY'
    ) THEN
        RAISE EXCEPTION 'FAIL: student foreign key is missing';
    END IF;


    IF NOT EXISTS (
        SELECT 1
        FROM information_schema.table_constraints
        WHERE table_schema = 'public'
        AND table_name = 'enrollments'
        AND constraint_name = 'fk_course'
        AND constraint_type = 'FOREIGN KEY'
    ) THEN
        RAISE EXCEPTION 'FAIL: course foreign key is missing';
    END IF;


    RAISE NOTICE 'PASS: All database schema checks were successful.';


END $$;
