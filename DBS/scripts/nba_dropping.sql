-- dropping tables

BEGIN
   EXECUTE IMMEDIATE 'DROP TABLE mentor';
   DBMS_OUTPUT.PUT_LINE('Dropped table mentor');
EXCEPTION
   WHEN OTHERS THEN
      IF SQLCODE != -942 THEN -- Table not found error
         RAISE;
      END IF;
END;
/

BEGIN
   EXECUTE IMMEDIATE 'DROP TABLE participate';
   DBMS_OUTPUT.PUT_LINE('Dropped table participate');
EXCEPTION
   WHEN OTHERS THEN
      IF SQLCODE != -942 THEN -- Table not found error
         RAISE;
      END IF;
END;
/

BEGIN
   EXECUTE IMMEDIATE 'DROP TABLE Arena';
   DBMS_OUTPUT.PUT_LINE('Dropped table Arena');
EXCEPTION
   WHEN OTHERS THEN
      IF SQLCODE != -942 THEN -- Table not found error
         RAISE;
      END IF;
END;
/

BEGIN
   EXECUTE IMMEDIATE 'DROP TABLE Game';
   DBMS_OUTPUT.PUT_LINE('Dropped table Game');
EXCEPTION
   WHEN OTHERS THEN
      IF SQLCODE != -942 THEN -- Table not found error
         RAISE;
      END IF;
END;
/

BEGIN
   EXECUTE IMMEDIATE 'DROP TABLE Stats';
   DBMS_OUTPUT.PUT_LINE('Dropped table Stats');
EXCEPTION
   WHEN OTHERS THEN
      IF SQLCODE != -942 THEN -- Table not found error
         RAISE;
      END IF;
END;
/

BEGIN
   EXECUTE IMMEDIATE 'DROP TABLE Player';
   DBMS_OUTPUT.PUT_LINE('Dropped table Player');
EXCEPTION
   WHEN OTHERS THEN
      IF SQLCODE != -942 THEN -- Table not found error
         RAISE;
      END IF;
END;
/

BEGIN
   EXECUTE IMMEDIATE 'DROP TABLE Team';
   DBMS_OUTPUT.PUT_LINE('Dropped table Team');
EXCEPTION
   WHEN OTHERS THEN
      IF SQLCODE != -942 THEN -- Table not found error
         RAISE;
      END IF;
END;
/