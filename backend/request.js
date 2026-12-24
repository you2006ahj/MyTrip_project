import pool from "./config/db";
import {CheckCredentials} from "./query"



export function checkCredentialsExists(){
    return pool.query(CheckCredentials);
}