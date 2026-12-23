declare align 8 ptr @rt_alloc_words(i64)
declare i64 @rt_cons(i64, i64)
declare i64 @rt_car(i64)
declare i64 @rt_cdr(i64)
declare i64 @rt_set_car(i64, i64)
declare i64 @rt_set_cdr(i64, i64)
declare i64 @rt_box(i64)
declare i64 @rt_unbox(i64)
declare i64 @rt_set_box(i64, i64)
declare i64 @rt_add(i64, i64)
declare i64 @rt_sub(i64, i64)
declare i64 @rt_mul(i64, i64)
declare i64 @rt_div(i64, i64)
declare i64 @rt_quotient(i64, i64)
declare i64 @rt_remainder(i64, i64)
declare i64 @rt_modulo(i64, i64)
declare i64 @rt_num_eq(i64, i64)
declare i64 @rt_lt(i64, i64)
declare i64 @rt_make_flonum(double)
declare i64 @rt_string_to_flonum(i64)
declare i64 @rt_flonum_to_string(i64)
declare i64 @rt_flonum_p(i64)
declare i64 @rt_number_p(i64)
declare i64 @rt_real_p(i64)
declare i64 @rt_inexact_p(i64)
declare i64 @rt_exact_to_inexact(i64)
declare i64 @rt_inexact_to_exact(i64)
declare i64 @rt_finite_p(i64)
declare i64 @rt_nan_p(i64)
declare i64 @rt_flo_floor(i64)
declare i64 @rt_flo_ceiling(i64)
declare i64 @rt_flo_truncate(i64)
declare i64 @rt_flo_round(i64)
declare i64 @rt_sqrt(i64)
declare i64 @rt_exp(i64)
declare i64 @rt_log(i64)
declare i64 @rt_sin(i64)
declare i64 @rt_cos(i64)
declare i64 @rt_tan(i64)
declare i64 @rt_asin(i64)
declare i64 @rt_acos(i64)
declare i64 @rt_atan(i64)
declare i64 @rt_atan2(i64, i64)
declare i64 @rt_pow(i64, i64)
declare i64 @rt_write_char(i64)
declare i64 @rt_null_p(i64)
declare i64 @rt_pair_p(i64)
declare i64 @rt_procedure_p(i64)
declare i64 @rt_make_string_1(i64)
declare i64 @rt_make_vector_1(i64)
declare i64 @rt_make_bytevector_1(i64)
declare i64 @rt_port_write_string_from(i64, i64, i64)
declare i64 @rt_port_write_string_range(i64, i64, i64, i64)
declare i64 @rt_port_write_u8(i64, i64)
declare i64 @rt_port_write_bytes(i64, i64, i64, i64)
declare i64 @rt_string_copy_from(i64, i64)
declare i64 @rt_eq_p(i64, i64)
declare i64 @rt_eqv_p(i64, i64)
declare i64 @rt_equal(i64, i64)
declare i64 @rt_not(i64)
declare i64 @rt_intern(ptr)
declare i64 @rt_make_string(ptr, i64)
declare i64 @rt_char_to_integer(i64)
declare i64 @rt_integer_to_char(i64)
declare i64 @rt_string_length(i64)
declare i64 @rt_string_ref(i64, i64)
declare i64 @rt_substring(i64, i64, i64)
declare i64 @rt_string_to_symbol(i64)
declare i64 @rt_string_eq(i64, i64)
declare i64 @rt_string_append(i64, i64)
declare i64 @rt_string_append_list(i64)
declare i64 @rt_mutable_p(i64)
declare i64 @rt_freeze(i64)
declare i64 @rt_symbol_to_string(i64)
declare i64 @rt_list_to_string(i64)
declare i64 @rt_make_string_fill(i64, i64)
declare i64 @rt_string_set(i64, i64, i64)
declare i64 @rt_string_copy(i64)
declare i64 @rt_make_vector(i64, i64)
declare i64 @rt_vector_ref(i64, i64)
declare i64 @rt_vector_set(i64, i64, i64)
declare i64 @rt_vector_length(i64)
declare i64 @rt_vector_p(i64)
declare i64 @rt_make_bytevector(i64, i64)
declare i64 @rt_bytevector_u8_ref(i64, i64)
declare i64 @rt_bytevector_u8_set(i64, i64, i64)
declare i64 @rt_bytevector_length(i64)
declare i64 @rt_bytevector_p(i64)
declare i64 @rt_hash(i64)
declare i64 @rt_eq_hash(i64)
declare i64 @rt_make_hash_table(i64)
declare i64 @rt_hash_table_p(i64)
declare i64 @rt_hash_table_spine(i64)
declare i64 @rt_make_record_type(i64)
declare i64 @rt_set_record_type_writer(ptr, i64, i64, i64)
declare i64 @rt_custom_write_recur(i64, i64)
declare i64 @rt_make_record(i64, i64)
declare i64 @rt_record_ref(i64, i64)
declare i64 @rt_record_set(i64, i64, i64)
declare i64 @rt_record_of_type_p(i64, i64)
declare i64 @rt_record_p(i64)
declare i64 @rt_list_to_mv(i64)
declare i64 @rt_mv_p(i64)
declare i64 @rt_mv_to_list(i64)
declare i64 @rt_symbol_p(i64)
declare i64 @rt_string_p(i64)
declare i64 @rt_char_p(i64)
declare i64 @rt_boolean_p(i64)
declare i64 @rt_integer_p(i64)
declare i64 @rt_exact_p(i64)
declare i64 @rt_read_all_stdin()
declare i64 @rt_stdin_refill(i64)
declare i64 @rt_stdin_drop(i64)
declare i64 @rt_stdin_ready()
declare i64 @rt_file_source_open(i64, i64)
declare i64 @rt_input_refill(i64)
declare i64 @rt_input_drop(i64, i64)
declare i64 @rt_input_ready(i64)
declare i64 @rt_input_close(i64)
declare i64 @rt_no_prelude_p()
declare i64 @rt_dump_level()
declare i64 @rt_stderr_write(i64, i64)
declare void @rt_set_form(ptr, i64)
declare i64 @rt_load_request(i64, i64, i64)
declare i64 @rt_load_invoke(i64)
declare i64 @rt_repl_mode()
declare i64 @rt_repl_input()
declare i64 @rt_repl_state_ref()
declare i64 @rt_repl_state_set(i64)
declare i64 @rt_root_slot(ptr, i64)
declare i64 @rt_display(i64)
declare i64 @rt_write_val(i64)
declare i64 @rt_write_simple_val(i64)
declare i64 @rt_write_shared_val(i64)
declare i64 @rt_newline()
declare i64 @rt_eof_object()
declare i64 @rt_eof_object_p(i64)
declare i64 @rt_read_file(i64)
declare i64 @rt_read_file_bytes(i64)
declare i64 @rt_write_file_bytes(i64, i64, i64)
declare i64 @rt_string_to_utf8(i64)
declare i64 @rt_utf8_to_string(i64)
declare i64 @rt_port_open_output_file(i64)
declare i64 @rt_port_open_output_string()
declare i64 @rt_port_output_storage(i64)
declare i64 @rt_port_get_output_string(i64)
declare i64 @rt_port_flush(i64)
declare i64 @rt_port_close(i64)
declare i64 @rt_set_current_output(i64)
declare i64 @rt_write_string(i64)
declare i64 @rt_port_display(i64, i64)
declare i64 @rt_port_write(i64, i64)
declare i64 @rt_port_write_simple(i64, i64)
declare i64 @rt_port_write_shared(i64, i64)
declare i64 @rt_port_newline(i64)
declare i64 @rt_port_write_char(i64, i64)
declare i64 @rt_port_write_string(i64, i64)
declare i64 @rt_command_line()
declare i64 @rt_platform_features()
declare i64 @rt_get_environment_variable(i64)
declare i64 @rt_get_environment_variables()
declare i64 @rt_current_jiffy()
declare i64 @rt_current_second()
declare i64 @rt_process_exit(i64)
declare i64 @rt_process_emergency_exit(i64)
declare i64 @rt_list_length(i64)
declare i64 @rt_build_rest(i64, i64, i64, ptr, ptr)
declare ptr @rt_apply_argv(i64, ptr, i64, i64)
declare void @rt_arity_error(i64, i64, ptr)
declare void @rt_check_callable(i64)
declare i64 @rt_error(i64, i64)
declare i64 @rt_raise(i64)
declare i64 @rt_make_error_object(i64, i64)
declare i64 @rt_make_error_object_kind(i64, i64, i64)
declare i64 @rt_error_object_kind(i64)
declare i64 @rt_set_trap_raiser(ptr, i64)
declare i64 @rt_trap_object()
declare i64 @rt_file_exists_p(i64)
declare i64 @rt_delete_file(i64)
declare i64 @rt_filesystem_directory_list(i64)
declare i64 @rt_filesystem_directory_status(i64)
declare i64 @rt_filesystem_symlink_status(i64)
declare i64 @rt_filesystem_replace_file(i64, i64)
declare i64 @rt_filesystem_create_directory(i64)
declare i64 @rt_filesystem_delete_directory(i64, i64)
declare i64 @rt_process_spawn(i64, i64, i64)
declare i64 @rt_process_read_all(i64)
declare i64 @rt_process_wait(i64)
declare i64 @rt_random_entropy(i64)
declare i64 @rt_escape_frame()
declare i64 @rt_escape_to(i64, i64)
declare i64 @rt_escape_live_p(i64)
declare i64 @rt_run_guarded(ptr, i64)
declare i64 @rt_error_object_p(i64)
declare i64 @rt_error_object_message(i64)
declare i64 @rt_error_object_irritants(i64)
declare {i64, i1} @llvm.sadd.with.overflow.i64(i64, i64)
declare {i64, i1} @llvm.ssub.with.overflow.i64(i64, i64)
declare {i64, i1} @llvm.smul.with.overflow.i64(i64, i64)

@.str.proc.0 = private unnamed_addr constant [10 x i8] c"fold-left\00"
@.proc.1 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.0, ptr null, i64 0 }
@"clo.emit.base:code:fold-left" = private constant [1 x i64] [i64 ptrtoint (ptr @"emit.base:code:fold-left" to i64)], align 8
@.str.proc.2 = private unnamed_addr constant [7 x i8] c"andmap\00"
@.proc.3 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.2, ptr null, i64 0 }
@"clo.emit.base:code:andmap" = private constant [1 x i64] [i64 ptrtoint (ptr @"emit.base:code:andmap" to i64)], align 8
@.str.proc.4 = private unnamed_addr constant [5 x i8] c"memp\00"
@.proc.5 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.4, ptr null, i64 0 }
@"clo.emit.base:code:memp" = private constant [1 x i64] [i64 ptrtoint (ptr @"emit.base:code:memp" to i64)], align 8
@.str.proc.6 = private unnamed_addr constant [10 x i8] c"list-head\00"
@.proc.7 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.6, ptr null, i64 0 }
@"clo.emit.base:code:list-head" = private constant [1 x i64] [i64 ptrtoint (ptr @"emit.base:code:list-head" to i64)], align 8
@.str.proc.8 = private unnamed_addr constant [14 x i8] c"%raise-kinded\00"
@.proc.9 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.8, ptr null, i64 0 }
@.str.lit.10 = private unnamed_addr constant [3 x i8] c": \00"
@.str.obj.11 = private constant { i64, i64, i64, ptr, ptr } { i64 65536, i64 2, i64 2, ptr @.str.lit.10, ptr null }, align 8
@"clo.emit.base:code:%raise-kinded" = private constant [1 x i64] [i64 ptrtoint (ptr @"emit.base:code:%raise-kinded" to i64)], align 8
@.str.proc.12 = private unnamed_addr constant [12 x i8] c"%read-error\00"
@.proc.13 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.12, ptr null, i64 0 }
@.str.sym.14 = private unnamed_addr constant [5 x i8] c"read\00"
@.sym.slot.15 = private global i64 0, align 8
@"clo.emit.base:code:%read-error" = private constant [1 x i64] [i64 ptrtoint (ptr @"emit.base:code:%read-error" to i64)], align 8
@"clo.emit.base:code_82" = private constant [1 x i64] [i64 ptrtoint (ptr @"emit.base:code_82" to i64)], align 8
@"clo.emit.base:code_86" = private constant [1 x i64] [i64 ptrtoint (ptr @"emit.base:code_86" to i64)], align 8
@.str.proc.16 = private unnamed_addr constant [16 x i8] c"with-parameters\00"
@.proc.17 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.16, ptr null, i64 0 }
@"clo.emit.base:code_78" = private constant [1 x i64] [i64 ptrtoint (ptr @"emit.base:code_78" to i64)], align 8
@"clo.emit.base:code:with-parameters" = private constant [1 x i64] [i64 ptrtoint (ptr @"emit.base:code:with-parameters" to i64)], align 8
@.str.proc.18 = private unnamed_addr constant [16 x i8] c"make-hash-table\00"
@.proc.19 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.18, ptr null, i64 0 }
@"clo.emit.base:code:make-hash-table" = private constant [1 x i64] [i64 ptrtoint (ptr @"emit.base:code:make-hash-table" to i64)], align 8
@.str.proc.20 = private unnamed_addr constant [19 x i8] c"make-eq-hash-table\00"
@.proc.21 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.20, ptr null, i64 0 }
@"clo.emit.base:code:make-eq-hash-table" = private constant [1 x i64] [i64 ptrtoint (ptr @"emit.base:code:make-eq-hash-table" to i64)], align 8
@.str.proc.22 = private unnamed_addr constant [12 x i8] c"hash-table?\00"
@.proc.23 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.22, ptr null, i64 0 }
@"clo.emit.base:code:hash-table?" = private constant [1 x i64] [i64 ptrtoint (ptr @"emit.base:code:hash-table?" to i64)], align 8
@.str.proc.24 = private unnamed_addr constant [10 x i8] c"%ht-count\00"
@.proc.25 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.24, ptr null, i64 0 }
@"clo.emit.base:code:%ht-count" = private constant [1 x i64] [i64 ptrtoint (ptr @"emit.base:code:%ht-count" to i64)], align 8
@.str.proc.26 = private unnamed_addr constant [12 x i8] c"%ht-buckets\00"
@.proc.27 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.26, ptr null, i64 0 }
@"clo.emit.base:code:%ht-buckets" = private constant [1 x i64] [i64 ptrtoint (ptr @"emit.base:code:%ht-buckets" to i64)], align 8
@.str.proc.28 = private unnamed_addr constant [14 x i8] c"%ht-identity?\00"
@.proc.29 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.28, ptr null, i64 0 }
@"clo.emit.base:code:%ht-identity?" = private constant [1 x i64] [i64 ptrtoint (ptr @"emit.base:code:%ht-identity?" to i64)], align 8
@.str.proc.30 = private unnamed_addr constant [15 x i8] c"%ht-set-count!\00"
@.proc.31 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.30, ptr null, i64 0 }
@"clo.emit.base:code:%ht-set-count!" = private constant [1 x i64] [i64 ptrtoint (ptr @"emit.base:code:%ht-set-count!" to i64)], align 8
@.str.proc.32 = private unnamed_addr constant [17 x i8] c"%ht-set-buckets!\00"
@.proc.33 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.32, ptr null, i64 0 }
@"clo.emit.base:code:%ht-set-buckets!" = private constant [1 x i64] [i64 ptrtoint (ptr @"emit.base:code:%ht-set-buckets!" to i64)], align 8
@.str.proc.34 = private unnamed_addr constant [9 x i8] c"%ht-hash\00"
@.proc.35 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.34, ptr null, i64 0 }
@"clo.emit.base:code:%ht-hash" = private constant [1 x i64] [i64 ptrtoint (ptr @"emit.base:code:%ht-hash" to i64)], align 8
@.str.proc.36 = private unnamed_addr constant [10 x i8] c"%ht-key=?\00"
@.proc.37 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.36, ptr null, i64 0 }
@"clo.emit.base:code:%ht-key=?" = private constant [1 x i64] [i64 ptrtoint (ptr @"emit.base:code:%ht-key=?" to i64)], align 8
@.str.proc.38 = private unnamed_addr constant [10 x i8] c"%ht-index\00"
@.proc.39 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.38, ptr null, i64 0 }
@"clo.emit.base:code:%ht-index" = private constant [1 x i64] [i64 ptrtoint (ptr @"emit.base:code:%ht-index" to i64)], align 8
@.str.proc.40 = private unnamed_addr constant [10 x i8] c"%ht-assoc\00"
@.proc.41 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.40, ptr null, i64 0 }
@"clo.emit.base:code:%ht-assoc" = private constant [1 x i64] [i64 ptrtoint (ptr @"emit.base:code:%ht-assoc" to i64)], align 8
@.str.proc.42 = private unnamed_addr constant [11 x i8] c"%ht-remove\00"
@.proc.43 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.42, ptr null, i64 0 }
@"clo.emit.base:code:%ht-remove" = private constant [1 x i64] [i64 ptrtoint (ptr @"emit.base:code:%ht-remove" to i64)], align 8
@.str.proc.44 = private unnamed_addr constant [23 x i8] c"hash-table-ref/default\00"
@.proc.45 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.44, ptr null, i64 0 }
@"clo.emit.base:code:hash-table-ref/default" = private constant [1 x i64] [i64 ptrtoint (ptr @"emit.base:code:hash-table-ref/default" to i64)], align 8
@.str.proc.46 = private unnamed_addr constant [21 x i8] c"hash-table-contains?\00"
@.proc.47 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.46, ptr null, i64 0 }
@"clo.emit.base:code:hash-table-contains?" = private constant [1 x i64] [i64 ptrtoint (ptr @"emit.base:code:hash-table-contains?" to i64)], align 8
@.str.proc.48 = private unnamed_addr constant [15 x i8] c"hash-table-ref\00"
@.proc.49 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.48, ptr null, i64 0 }
@.str.lit.50 = private unnamed_addr constant [30 x i8] c"hash-table-ref: key not found\00"
@.str.obj.51 = private constant { i64, i64, i64, ptr, ptr } { i64 65536, i64 29, i64 29, ptr @.str.lit.50, ptr null }, align 8
@"clo.emit.base:code:hash-table-ref" = private constant [1 x i64] [i64 ptrtoint (ptr @"emit.base:code:hash-table-ref" to i64)], align 8
@.str.proc.52 = private unnamed_addr constant [16 x i8] c"hash-table-set!\00"
@.proc.53 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.52, ptr null, i64 0 }
@"clo.emit.base:code:hash-table-set!" = private constant [1 x i64] [i64 ptrtoint (ptr @"emit.base:code:hash-table-set!" to i64)], align 8
@.str.proc.54 = private unnamed_addr constant [19 x i8] c"hash-table-delete!\00"
@.proc.55 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.54, ptr null, i64 0 }
@"clo.emit.base:code:hash-table-delete!" = private constant [1 x i64] [i64 ptrtoint (ptr @"emit.base:code:hash-table-delete!" to i64)], align 8
@.str.proc.56 = private unnamed_addr constant [6 x i8] c"bloop\00"
@.proc.57 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.56, ptr null, i64 0 }
@.str.proc.58 = private unnamed_addr constant [5 x i8] c"loop\00"
@.proc.59 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.58, ptr null, i64 0 }
@.str.proc.60 = private unnamed_addr constant [10 x i8] c"%ht-grow!\00"
@.proc.61 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.60, ptr null, i64 0 }
@"clo.emit.base:code:%ht-grow!" = private constant [1 x i64] [i64 ptrtoint (ptr @"emit.base:code:%ht-grow!" to i64)], align 8
@.str.proc.62 = private unnamed_addr constant [16 x i8] c"hash-table-size\00"
@.proc.63 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.62, ptr null, i64 0 }
@"clo.emit.base:code:hash-table-size" = private constant [1 x i64] [i64 ptrtoint (ptr @"emit.base:code:hash-table-size" to i64)], align 8
@.str.proc.64 = private unnamed_addr constant [17 x i8] c"%ht-fold-buckets\00"
@.proc.65 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.64, ptr null, i64 0 }
@"clo.emit.base:code:%ht-fold-buckets" = private constant [1 x i64] [i64 ptrtoint (ptr @"emit.base:code:%ht-fold-buckets" to i64)], align 8
@.str.proc.66 = private unnamed_addr constant [5 x i8] c"loop\00"
@.proc.67 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.66, ptr null, i64 0 }
@.str.proc.68 = private unnamed_addr constant [18 x i8] c"hash-table->alist\00"
@.proc.69 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.68, ptr null, i64 0 }
@"clo.emit.base:code:hash-table->alist" = private constant [1 x i64] [i64 ptrtoint (ptr @"emit.base:code:hash-table->alist" to i64)], align 8
@.str.proc.70 = private unnamed_addr constant [16 x i8] c"hash-table-keys\00"
@.proc.71 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.70, ptr null, i64 0 }
@"clo.emit.base:code_192" = private constant [1 x i64] [i64 ptrtoint (ptr @"emit.base:code_192" to i64)], align 8
@"clo.emit.base:code:hash-table-keys" = private constant [1 x i64] [i64 ptrtoint (ptr @"emit.base:code:hash-table-keys" to i64)], align 8
@.str.proc.72 = private unnamed_addr constant [18 x i8] c"hash-table-values\00"
@.proc.73 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.72, ptr null, i64 0 }
@"clo.emit.base:code_197" = private constant [1 x i64] [i64 ptrtoint (ptr @"emit.base:code_197" to i64)], align 8
@"clo.emit.base:code:hash-table-values" = private constant [1 x i64] [i64 ptrtoint (ptr @"emit.base:code:hash-table-values" to i64)], align 8
@.str.proc.74 = private unnamed_addr constant [5 x i8] c"loop\00"
@.proc.75 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.74, ptr null, i64 0 }
@.str.lit.76 = private unnamed_addr constant [2 x i8] c":\00"
@.str.obj.77 = private constant { i64, i64, i64, ptr, ptr } { i64 65536, i64 1, i64 1, ptr @.str.lit.76, ptr null }, align 8
@.str.lit.78 = private unnamed_addr constant [9 x i8] c": read: \00"
@.str.obj.79 = private constant { i64, i64, i64, ptr, ptr } { i64 65536, i64 8, i64 8, ptr @.str.lit.78, ptr null }, align 8
@.str.proc.80 = private unnamed_addr constant [10 x i8] c"rd-report\00"
@.proc.81 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.80, ptr null, i64 0 }
@.str.sym.82 = private unnamed_addr constant [17 x i8] c"rd-block-comment\00"
@.sym.slot.83 = private global i64 0, align 8
@.str.lit.84 = private unnamed_addr constant [30 x i8] c"unterminated block comment #|\00"
@.str.obj.85 = private constant { i64, i64, i64, ptr, ptr } { i64 65536, i64 29, i64 29, ptr @.str.lit.84, ptr null }, align 8
@.str.lit.86 = private unnamed_addr constant [17 x i8] c" opened at index\00"
@.str.obj.87 = private constant { i64, i64, i64, ptr, ptr } { i64 65536, i64 16, i64 16, ptr @.str.lit.86, ptr null }, align 8
@.str.sym.88 = private unnamed_addr constant [7 x i8] c"rd-bar\00"
@.sym.slot.89 = private global i64 0, align 8
@.str.lit.90 = private unnamed_addr constant [26 x i8] c"unterminated |identifier|\00"
@.str.obj.91 = private constant { i64, i64, i64, ptr, ptr } { i64 65536, i64 25, i64 25, ptr @.str.lit.90, ptr null }, align 8
@.str.sym.92 = private unnamed_addr constant [21 x i8] c"rd-unterminated-list\00"
@.sym.slot.93 = private global i64 0, align 8
@.str.lit.94 = private unnamed_addr constant [14 x i8] c"unterminated \00"
@.str.obj.95 = private constant { i64, i64, i64, ptr, ptr } { i64 65536, i64 13, i64 13, ptr @.str.lit.94, ptr null }, align 8
@.str.lit.96 = private unnamed_addr constant [7 x i8] c"list [\00"
@.str.obj.97 = private constant { i64, i64, i64, ptr, ptr } { i64 65536, i64 6, i64 6, ptr @.str.lit.96, ptr null }, align 8
@.str.lit.98 = private unnamed_addr constant [16 x i8] c"bytevector #u8(\00"
@.str.obj.99 = private constant { i64, i64, i64, ptr, ptr } { i64 65536, i64 15, i64 15, ptr @.str.lit.98, ptr null }, align 8
@.str.lit.100 = private unnamed_addr constant [10 x i8] c"vector #(\00"
@.str.obj.101 = private constant { i64, i64, i64, ptr, ptr } { i64 65536, i64 9, i64 9, ptr @.str.lit.100, ptr null }, align 8
@.str.lit.102 = private unnamed_addr constant [7 x i8] c"list (\00"
@.str.obj.103 = private constant { i64, i64, i64, ptr, ptr } { i64 65536, i64 6, i64 6, ptr @.str.lit.102, ptr null }, align 8
@.str.sym.104 = private unnamed_addr constant [23 x i8] c"rd-unterminated-string\00"
@.sym.slot.105 = private global i64 0, align 8
@.str.lit.106 = private unnamed_addr constant [22 x i8] c"unterminated string \22\00"
@.str.obj.107 = private constant { i64, i64, i64, ptr, ptr } { i64 65536, i64 21, i64 21, ptr @.str.lit.106, ptr null }, align 8
@.str.sym.108 = private unnamed_addr constant [13 x i8] c"rd-char-name\00"
@.sym.slot.109 = private global i64 0, align 8
@.str.lit.110 = private unnamed_addr constant [23 x i8] c"unknown character name\00"
@.str.obj.111 = private constant { i64, i64, i64, ptr, ptr } { i64 65536, i64 22, i64 22, ptr @.str.lit.110, ptr null }, align 8
@.str.sym.112 = private unnamed_addr constant [14 x i8] c"rd-hash-token\00"
@.sym.slot.113 = private global i64 0, align 8
@.str.lit.114 = private unnamed_addr constant [45 x i8] c"not a boolean; write #t, #true, #f or #false\00"
@.str.obj.115 = private constant { i64, i64, i64, ptr, ptr } { i64 65536, i64 44, i64 44, ptr @.str.lit.114, ptr null }, align 8
@.str.sym.116 = private unnamed_addr constant [19 x i8] c"rd-label-duplicate\00"
@.sym.slot.117 = private global i64 0, align 8
@.str.lit.118 = private unnamed_addr constant [22 x i8] c"duplicate datum label\00"
@.str.obj.119 = private constant { i64, i64, i64, ptr, ptr } { i64 65536, i64 21, i64 21, ptr @.str.lit.118, ptr null }, align 8
@.str.sym.120 = private unnamed_addr constant [20 x i8] c"rd-label-unresolved\00"
@.sym.slot.121 = private global i64 0, align 8
@.str.lit.122 = private unnamed_addr constant [48 x i8] c"datum label reference has no earlier definition\00"
@.str.obj.123 = private constant { i64, i64, i64, ptr, ptr } { i64 65536, i64 47, i64 47, ptr @.str.lit.122, ptr null }, align 8
@.str.sym.124 = private unnamed_addr constant [14 x i8] c"rd-label-self\00"
@.sym.slot.125 = private global i64 0, align 8
@.str.lit.126 = private unnamed_addr constant [56 x i8] c"datum label cannot be defined as only its own reference\00"
@.str.obj.127 = private constant { i64, i64, i64, ptr, ptr } { i64 65536, i64 55, i64 55, ptr @.str.lit.126, ptr null }, align 8
@.str.sym.128 = private unnamed_addr constant [9 x i8] c"rd-label\00"
@.sym.slot.129 = private global i64 0, align 8
@.str.lit.130 = private unnamed_addr constant [22 x i8] c"malformed datum label\00"
@.str.obj.131 = private constant { i64, i64, i64, ptr, ptr } { i64 65536, i64 21, i64 21, ptr @.str.lit.130, ptr null }, align 8
@.str.sym.132 = private unnamed_addr constant [7 x i8] c"rd-eof\00"
@.sym.slot.133 = private global i64 0, align 8
@.str.lit.134 = private unnamed_addr constant [40 x i8] c"end of input where a datum was expected\00"
@.str.obj.135 = private constant { i64, i64, i64, ptr, ptr } { i64 65536, i64 39, i64 39, ptr @.str.lit.134, ptr null }, align 8
@.str.lit.136 = private unnamed_addr constant [11 x i8] c", at index\00"
@.str.obj.137 = private constant { i64, i64, i64, ptr, ptr } { i64 65536, i64 10, i64 10, ptr @.str.lit.136, ptr null }, align 8
@.str.sym.138 = private unnamed_addr constant [14 x i8] c"rd-unexpected\00"
@.sym.slot.139 = private global i64 0, align 8
@.str.lit.140 = private unnamed_addr constant [14 x i8] c"no datum here\00"
@.str.obj.141 = private constant { i64, i64, i64, ptr, ptr } { i64 65536, i64 13, i64 13, ptr @.str.lit.140, ptr null }, align 8
@.str.sym.142 = private unnamed_addr constant [12 x i8] c"rd-rational\00"
@.sym.slot.143 = private global i64 0, align 8
@.str.lit.144 = private unnamed_addr constant [57 x i8] c"rational literal syntax is not supported -- Emit has no \00"
@.str.obj.145 = private constant { i64, i64, i64, ptr, ptr } { i64 65536, i64 56, i64 56, ptr @.str.lit.144, ptr null }, align 8
@.str.lit.146 = private unnamed_addr constant [39 x i8] c"exact rationals; write 0.5, or (/ 1 2)\00"
@.str.obj.147 = private constant { i64, i64, i64, ptr, ptr } { i64 65536, i64 38, i64 38, ptr @.str.lit.146, ptr null }, align 8
@.str.lit.148 = private unnamed_addr constant [20 x i8] c"unrecognized syntax\00"
@.str.obj.149 = private constant { i64, i64, i64, ptr, ptr } { i64 65536, i64 19, i64 19, ptr @.str.lit.148, ptr null }, align 8
@"clo.emit.base:code:rd-report" = private constant [1 x i64] [i64 ptrtoint (ptr @"emit.base:code:rd-report" to i64)], align 8
@.str.proc.150 = private unnamed_addr constant [17 x i8] c"read-from-string\00"
@.proc.151 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.150, ptr null, i64 0 }
@"clo.emit.base:code:read-from-string" = private constant [1 x i64] [i64 ptrtoint (ptr @"emit.base:code:read-from-string" to i64)], align 8
@.str.proc.152 = private unnamed_addr constant [21 x i8] c"read-all-from-string\00"
@.proc.153 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.152, ptr null, i64 0 }
@"clo.emit.base:code:read-all-from-string" = private constant [1 x i64] [i64 ptrtoint (ptr @"emit.base:code:read-all-from-string" to i64)], align 8
@.str.proc.154 = private unnamed_addr constant [24 x i8] c"read-all-from-string-ci\00"
@.proc.155 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.154, ptr null, i64 0 }
@"clo.emit.base:code:read-all-from-string-ci" = private constant [1 x i64] [i64 ptrtoint (ptr @"emit.base:code:read-all-from-string-ci" to i64)], align 8
@.str.proc.156 = private unnamed_addr constant [21 x i8] c"read-all-from-source\00"
@.proc.157 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.156, ptr null, i64 0 }
@"clo.emit.base:code:read-all-from-source" = private constant [1 x i64] [i64 ptrtoint (ptr @"emit.base:code:read-all-from-source" to i64)], align 8
@.str.proc.158 = private unnamed_addr constant [24 x i8] c"read-all-from-source-ci\00"
@.proc.159 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.158, ptr null, i64 0 }
@"clo.emit.base:code:read-all-from-source-ci" = private constant [1 x i64] [i64 ptrtoint (ptr @"emit.base:code:read-all-from-source-ci" to i64)], align 8
@.str.proc.160 = private unnamed_addr constant [5 x i8] c"loop\00"
@.proc.161 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.160, ptr null, i64 0 }
@.str.proc.162 = private unnamed_addr constant [7 x i8] c"rd-all\00"
@.proc.163 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.162, ptr null, i64 0 }
@"clo.emit.base:code:rd-all" = private constant [1 x i64] [i64 ptrtoint (ptr @"emit.base:code:rd-all" to i64)], align 8
@.str.proc.164 = private unnamed_addr constant [13 x i8] c"port-closed?\00"
@.proc.165 = private unnamed_addr constant { ptr, ptr, i64 } { ptr @.str.proc.164, ptr null, i64 0 }
@"clo.emit.base:code:port-closed?" = private constant [1 x i64] [i64 ptrtoint (ptr @"emit.base:code:port-closed?" to i64)], align 8
@"scheme.base:zero?" = external global i64
@"scheme.base:raise" = external global i64
@"scheme.base:for-each" = external global i64
@"scheme.base:map" = external global i64
@"emit.internal:dynamic-wind" = external global i64
@"scheme.base:vector" = external global i64
@"scheme.base:error" = external global i64
@"scheme.base:number->string" = external global i64
@"scheme.base:char=?" = external global i64
@"emit.internal:rd-fail-pos" = external global i64
@"emit.internal:rd-token-at" = external global i64
@"emit.internal:rd-set-more!" = external global i64
@"emit.internal:rd-state" = external global i64
@"emit.internal:rd-finish" = external global i64
@"emit.internal:rd-datum" = external global i64
@"emit.internal:rd-skip-ws" = external global i64
@"emit.internal:rd-fail?" = external global i64
@"emit.internal:rd-state-child" = external global i64
@"scheme.base:reverse" = external global i64
declare fastcc i64 @"scheme.base:code:zero?"(i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, ptr)
declare fastcc i64 @"scheme.base:code:raise"(i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, ptr)
declare fastcc i64 @"scheme.base:code:for-each"(i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, ptr)
declare fastcc i64 @"min-entry:$scheme.base$ccode$cmap"(i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, ptr)
declare fastcc i64 @"emit.internal:code:dynamic-wind"(i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, ptr)
declare fastcc i64 @"scheme.base:code:vector"(i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, ptr)
declare fastcc i64 @"scheme.base:code:error"(i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, ptr)
declare fastcc i64 @"min-entry:$scheme.base$ccode$cnumber->string"(i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, ptr)
declare fastcc i64 @"min-entry:$scheme.base$ccode$cchar=?"(i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, ptr)
declare fastcc i64 @"emit.internal:code:rd-fail-pos"(i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, ptr)
declare fastcc i64 @"emit.internal:code:rd-token-at"(i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, ptr)
declare fastcc i64 @"emit.internal:code:rd-set-more!"(i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, ptr)
declare fastcc i64 @"emit.internal:code:rd-state"(i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, ptr)
declare fastcc i64 @"emit.internal:code:rd-finish"(i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, ptr)
declare fastcc i64 @"emit.internal:code:rd-datum"(i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, ptr)
declare fastcc i64 @"emit.internal:code:rd-skip-ws"(i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, ptr)
declare fastcc i64 @"emit.internal:code:rd-fail?"(i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, ptr)
declare fastcc i64 @"emit.internal:code:rd-state-child"(i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, ptr)
declare fastcc i64 @"scheme.base:code:reverse"(i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, ptr)
@"emit.base:__inited" = global i64 0
@"emit.base:fold-left" = global i64 0
@"emit.base:andmap" = global i64 0
@"emit.base:memp" = global i64 0
@"emit.base:list-head" = global i64 0
@"emit.base:%raise-kinded" = global i64 0
@"emit.base:%read-error" = global i64 0
@"emit.base:with-parameters" = global i64 0
@"emit.base:%ht-initial-buckets" = global i64 0
@"emit.base:%ht-load-factor" = global i64 0
@"emit.base:make-hash-table" = global i64 0
@"emit.base:make-eq-hash-table" = global i64 0
@"emit.base:hash-table?" = global i64 0
@"emit.base:%ht-count" = global i64 0
@"emit.base:%ht-buckets" = global i64 0
@"emit.base:%ht-identity?" = global i64 0
@"emit.base:%ht-set-count!" = global i64 0
@"emit.base:%ht-set-buckets!" = global i64 0
@"emit.base:%ht-hash" = global i64 0
@"emit.base:%ht-key=?" = global i64 0
@"emit.base:%ht-index" = global i64 0
@"emit.base:%ht-assoc" = global i64 0
@"emit.base:%ht-remove" = global i64 0
@"emit.base:hash-table-ref/default" = global i64 0
@"emit.base:hash-table-contains?" = global i64 0
@"emit.base:hash-table-ref" = global i64 0
@"emit.base:hash-table-set!" = global i64 0
@"emit.base:hash-table-delete!" = global i64 0
@"emit.base:%ht-grow!" = global i64 0
@"emit.base:hash-table-size" = global i64 0
@"emit.base:%ht-fold-buckets" = global i64 0
@"emit.base:hash-table->alist" = global i64 0
@"emit.base:hash-table-keys" = global i64 0
@"emit.base:hash-table-values" = global i64 0
@"emit.base:rd-report" = global i64 0
@"emit.base:read-from-string" = global i64 0
@"emit.base:read-all-from-string" = global i64 0
@"emit.base:read-all-from-string-ci" = global i64 0
@"emit.base:read-all-from-source" = global i64 0
@"emit.base:read-all-from-source-ci" = global i64 0
@"emit.base:rd-all" = global i64 0
@"emit.base:port-closed?" = global i64 0
define fastcc i64 @"emit.base:code:fold-left"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t1 = icmp eq i64 %argc, 3
  br i1 %t1, label %argok2, label %arityerr1
arityerr1:
  call void @rt_arity_error(i64 3, i64 %argc, ptr @.proc.1)
  unreachable
argok2:
  %t2 = call i64 @rt_null_p(i64 %a2)
  %t3 = icmp ne i64 %t2, 1
  br i1 %t3, label %then3, label %else4
then3:
  ret i64 %a1
else4:
  %t4 = call i64 @rt_car(i64 %a2)
  call void @rt_check_callable(i64 %a0)
  %t5 = and i64 %a0, -8
  %t6 = inttoptr i64 %t5 to ptr
  %t7 = load i64, ptr %t6
  %t8 = inttoptr i64 %t7 to ptr
  %t9 = call fastcc i64%t8(i64 %a0, i64 2, i64 %a1, i64 %t4, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t10 = call i64 @rt_cdr(i64 %a2)
  %t11 = load i64, ptr @"emit.base:fold-left"
  call void @rt_check_callable(i64 %t11)
  %t12 = and i64 %t11, -8
  %t13 = inttoptr i64 %t12 to ptr
  %t14 = load i64, ptr %t13
  %t15 = inttoptr i64 %t14 to ptr
  %t16 = musttail call fastcc i64 %t15(i64 %t11, i64 3, i64 %a0, i64 %t9, i64 %t10, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t16
}

define fastcc i64 @"emit.base:code:andmap"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t20 = icmp eq i64 %argc, 2
  br i1 %t20, label %argok6, label %arityerr5
arityerr5:
  call void @rt_arity_error(i64 2, i64 %argc, ptr @.proc.3)
  unreachable
argok6:
  %t21 = call i64 @rt_null_p(i64 %a1)
  %t22 = icmp ne i64 %t21, 1
  br i1 %t22, label %then7, label %else8
then7:
  ret i64 257
else8:
  %t23 = call i64 @rt_car(i64 %a1)
  call void @rt_check_callable(i64 %a0)
  %t24 = and i64 %a0, -8
  %t25 = inttoptr i64 %t24 to ptr
  %t26 = load i64, ptr %t25
  %t27 = inttoptr i64 %t26 to ptr
  %t28 = call fastcc i64%t27(i64 %a0, i64 1, i64 %t23, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t29 = icmp ne i64 %t28, 1
  br i1 %t29, label %then9, label %else10
then9:
  %t30 = call i64 @rt_cdr(i64 %a1)
  %t31 = load i64, ptr @"emit.base:andmap"
  call void @rt_check_callable(i64 %t31)
  %t32 = and i64 %t31, -8
  %t33 = inttoptr i64 %t32 to ptr
  %t34 = load i64, ptr %t33
  %t35 = inttoptr i64 %t34 to ptr
  %t36 = musttail call fastcc i64 %t35(i64 %t31, i64 2, i64 %a0, i64 %t30, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t36
else10:
  ret i64 1
}

define fastcc i64 @"emit.base:code:memp"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t40 = icmp eq i64 %argc, 2
  br i1 %t40, label %argok12, label %arityerr11
arityerr11:
  call void @rt_arity_error(i64 2, i64 %argc, ptr @.proc.5)
  unreachable
argok12:
  %t41 = call i64 @rt_null_p(i64 %a1)
  %t42 = icmp ne i64 %t41, 1
  br i1 %t42, label %then13, label %else14
then13:
  ret i64 1
else14:
  %t43 = call i64 @rt_car(i64 %a1)
  call void @rt_check_callable(i64 %a0)
  %t44 = and i64 %a0, -8
  %t45 = inttoptr i64 %t44 to ptr
  %t46 = load i64, ptr %t45
  %t47 = inttoptr i64 %t46 to ptr
  %t48 = call fastcc i64%t47(i64 %a0, i64 1, i64 %t43, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t49 = icmp ne i64 %t48, 1
  br i1 %t49, label %then15, label %else16
then15:
  ret i64 %a1
else16:
  %t50 = call i64 @rt_cdr(i64 %a1)
  %t51 = load i64, ptr @"emit.base:memp"
  call void @rt_check_callable(i64 %t51)
  %t52 = and i64 %t51, -8
  %t53 = inttoptr i64 %t52 to ptr
  %t54 = load i64, ptr %t53
  %t55 = inttoptr i64 %t54 to ptr
  %t56 = musttail call fastcc i64 %t55(i64 %t51, i64 2, i64 %a0, i64 %t50, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t56
}

define fastcc i64 @"emit.base:code:list-head"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t60 = icmp eq i64 %argc, 2
  br i1 %t60, label %argok18, label %arityerr17
arityerr17:
  call void @rt_arity_error(i64 2, i64 %argc, ptr @.proc.7)
  unreachable
argok18:
  %t61 = load i64, ptr @"scheme.base:zero?"
  %t62 = call fastcc i64 @"scheme.base:code:zero?"(i64 %t61, i64 1, i64 %a1, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t63 = icmp ne i64 %t62, 1
  br i1 %t63, label %then19, label %else20
then19:
  ret i64 2
else20:
  %t64 = call i64 @rt_car(i64 %a0)
  %t65 = call i64 @rt_cdr(i64 %a0)
  %t66 = or i64 %a1, 8
  %t67 = and i64 %t66, 7
  %t68 = icmp eq i64 %t67, 0
  br i1 %t68, label %fixfast21, label %fixslow22
fixfast21:
  %t69 = call {i64, i1} @llvm.ssub.with.overflow.i64(i64 %a1, i64 8)
  %t70 = extractvalue {i64, i1} %t69, 0
  %t71 = extractvalue {i64, i1} %t69, 1
  br i1 %t71, label %fixslow22, label %fixmerge23
fixslow22:
  %t72 = call i64 @rt_sub(i64 %a1, i64 8)
  br label %fixmerge23
fixmerge23:
  %t73 = phi i64 [ %t70, %fixfast21 ], [ %t72, %fixslow22 ]
  %t74 = load i64, ptr @"emit.base:list-head"
  call void @rt_check_callable(i64 %t74)
  %t75 = and i64 %t74, -8
  %t76 = inttoptr i64 %t75 to ptr
  %t77 = load i64, ptr %t76
  %t78 = inttoptr i64 %t77 to ptr
  %t79 = call fastcc i64%t78(i64 %t74, i64 2, i64 %t65, i64 %t73, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t80 = call i64 @rt_cons(i64 %t64, i64 %t79)
  ret i64 %t80
}

define fastcc i64 @"emit.base:code:%raise-kinded"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t84 = icmp eq i64 %argc, 3
  br i1 %t84, label %argok25, label %arityerr24
arityerr24:
  call void @rt_arity_error(i64 3, i64 %argc, ptr @.proc.9)
  unreachable
argok25:
  %t85 = call i64 @rt_string_p(i64 %a1)
  %t86 = icmp ne i64 %t85, 1
  br i1 %t86, label %then26, label %else27
then26:
  %t87 = call i64 @rt_make_error_object_kind(i64 %a1, i64 %a2, i64 %a0)
  %t88 = load i64, ptr @"scheme.base:raise"
  %t89 = musttail call fastcc i64 @"scheme.base:code:raise"(i64 %t88, i64 1, i64 %t87, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t89
else27:
  %t90 = call i64 @rt_symbol_to_string(i64 %a1)
  %t91 = ptrtoint ptr @.str.obj.11 to i64
  %t92 = or i64 %t91, 7
  %t93 = call i64 @rt_car(i64 %a2)
  %t94 = call i64 @rt_string_append(i64 %t92, i64 %t93)
  %t95 = call i64 @rt_string_append(i64 %t90, i64 %t94)
  %t96 = call i64 @rt_cdr(i64 %a2)
  %t97 = call i64 @rt_make_error_object_kind(i64 %t95, i64 %t96, i64 %a0)
  %t98 = load i64, ptr @"scheme.base:raise"
  %t99 = musttail call fastcc i64 @"scheme.base:code:raise"(i64 %t98, i64 1, i64 %t97, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t99
}

define fastcc i64 @"emit.base:code:%read-error"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %restspill = alloca [8 x i64], align 8
  %t103 = icmp sge i64 %argc, 1
  br i1 %t103, label %argok29, label %arityerr28
arityerr28:
  call void @rt_arity_error(i64 1, i64 %argc, ptr @.proc.13)
  unreachable
argok29:
  %t104 = getelementptr i64, ptr %restspill, i64 0
  store i64 %a0, ptr %t104
  %t105 = getelementptr i64, ptr %restspill, i64 1
  store i64 %a1, ptr %t105
  %t106 = getelementptr i64, ptr %restspill, i64 2
  store i64 %a2, ptr %t106
  %t107 = getelementptr i64, ptr %restspill, i64 3
  store i64 %a3, ptr %t107
  %t108 = getelementptr i64, ptr %restspill, i64 4
  store i64 %a4, ptr %t108
  %t109 = getelementptr i64, ptr %restspill, i64 5
  store i64 %a5, ptr %t109
  %t110 = getelementptr i64, ptr %restspill, i64 6
  store i64 %a6, ptr %t110
  %t111 = getelementptr i64, ptr %restspill, i64 7
  store i64 %a7, ptr %t111
  %t112 = call i64 @rt_build_rest(i64 %argc, i64 1, i64 8, ptr %restspill, ptr %overflow)
  %t113 = load i64, ptr @.sym.slot.15
  %t114 = icmp eq i64 %t113, 0
  br i1 %t114, label %intern30, label %interned31
intern30:
  %t115 = call i64 @rt_intern(ptr @.str.sym.14)
  store i64 %t115, ptr @.sym.slot.15
  br label %interned31
interned31:
  %t116 = phi i64 [ %t113, %argok29 ], [ %t115, %intern30 ]
  %t117 = load i64, ptr @"emit.base:%raise-kinded"
  call void @rt_check_callable(i64 %t117)
  %t118 = and i64 %t117, -8
  %t119 = inttoptr i64 %t118 to ptr
  %t120 = load i64, ptr %t119
  %t121 = inttoptr i64 %t120 to ptr
  %t122 = musttail call fastcc i64 %t121(i64 %t117, i64 3, i64 %t116, i64 %a0, i64 %t112, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t122
}

define fastcc i64 @"min-entry:$emit.base$ccode$c%read-error"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t123 = load i64, ptr @.sym.slot.15
  %t124 = icmp eq i64 %t123, 0
  br i1 %t124, label %intern32, label %interned33
intern32:
  %t125 = call i64 @rt_intern(ptr @.str.sym.14)
  store i64 %t125, ptr @.sym.slot.15
  br label %interned33
interned33:
  %t126 = phi i64 [ %t123, %entry ], [ %t125, %intern32 ]
  %t127 = load i64, ptr @"emit.base:%raise-kinded"
  call void @rt_check_callable(i64 %t127)
  %t128 = and i64 %t127, -8
  %t129 = inttoptr i64 %t128 to ptr
  %t130 = load i64, ptr %t129
  %t131 = inttoptr i64 %t130 to ptr
  %t132 = musttail call fastcc i64 %t131(i64 %t127, i64 3, i64 %t126, i64 %a0, i64 2, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t132
}

define fastcc i64 @"emit.base:code_78"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t136 = icmp eq i64 %argc, 1
  br i1 %t136, label %argok35, label %arityerr34
arityerr34:
  call void @rt_arity_error(i64 1, i64 %argc, ptr null)
  unreachable
argok35:
  call void @rt_check_callable(i64 %a0)
  %t137 = and i64 %a0, -8
  %t138 = inttoptr i64 %t137 to ptr
  %t139 = load i64, ptr %t138
  %t140 = inttoptr i64 %t139 to ptr
  %t141 = musttail call fastcc i64 %t140(i64 %a0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t141
}

define fastcc i64 @"emit.base:code_82"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t142 = icmp eq i64 %argc, 2
  br i1 %t142, label %argok37, label %arityerr36
arityerr36:
  call void @rt_arity_error(i64 2, i64 %argc, ptr null)
  unreachable
argok37:
  call void @rt_check_callable(i64 %a0)
  %t143 = and i64 %a0, -8
  %t144 = inttoptr i64 %t143 to ptr
  %t145 = load i64, ptr %t144
  %t146 = inttoptr i64 %t145 to ptr
  %t147 = musttail call fastcc i64 %t146(i64 %a0, i64 1, i64 %a1, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t147
}

define fastcc i64 @"emit.base:code_80"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t148 = icmp eq i64 %argc, 0
  br i1 %t148, label %argok39, label %arityerr38
arityerr38:
  call void @rt_arity_error(i64 0, i64 %argc, ptr null)
  unreachable
argok39:
  %t149 = ptrtoint ptr @"clo.emit.base:code_82" to i64
  %t150 = or i64 %t149, 4
  %t151 = and i64 %self, -8
  %t152 = inttoptr i64 %t151 to ptr
  %t153 = getelementptr i64, ptr %t152, i64 1
  %t154 = load i64, ptr %t153
  %t155 = and i64 %self, -8
  %t156 = inttoptr i64 %t155 to ptr
  %t157 = getelementptr i64, ptr %t156, i64 2
  %t158 = load i64, ptr %t157
  %t159 = load i64, ptr @"scheme.base:for-each"
  %t160 = musttail call fastcc i64 @"scheme.base:code:for-each"(i64 %t159, i64 3, i64 %t150, i64 %t154, i64 %t158, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t160
}

define fastcc i64 @"emit.base:code_86"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t161 = icmp eq i64 %argc, 2
  br i1 %t161, label %argok41, label %arityerr40
arityerr40:
  call void @rt_arity_error(i64 2, i64 %argc, ptr null)
  unreachable
argok41:
  call void @rt_check_callable(i64 %a0)
  %t162 = and i64 %a0, -8
  %t163 = inttoptr i64 %t162 to ptr
  %t164 = load i64, ptr %t163
  %t165 = inttoptr i64 %t164 to ptr
  %t166 = musttail call fastcc i64 %t165(i64 %a0, i64 2, i64 %a1, i64 1, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t166
}

define fastcc i64 @"emit.base:code_84"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t167 = icmp eq i64 %argc, 0
  br i1 %t167, label %argok43, label %arityerr42
arityerr42:
  call void @rt_arity_error(i64 0, i64 %argc, ptr null)
  unreachable
argok43:
  %t168 = ptrtoint ptr @"clo.emit.base:code_86" to i64
  %t169 = or i64 %t168, 4
  %t170 = and i64 %self, -8
  %t171 = inttoptr i64 %t170 to ptr
  %t172 = getelementptr i64, ptr %t171, i64 1
  %t173 = load i64, ptr %t172
  %t174 = and i64 %self, -8
  %t175 = inttoptr i64 %t174 to ptr
  %t176 = getelementptr i64, ptr %t175, i64 2
  %t177 = load i64, ptr %t176
  %t178 = load i64, ptr @"scheme.base:for-each"
  %t179 = musttail call fastcc i64 @"scheme.base:code:for-each"(i64 %t178, i64 3, i64 %t169, i64 %t173, i64 %t177, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t179
}

define fastcc i64 @"emit.base:code:with-parameters"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t180 = icmp eq i64 %argc, 3
  br i1 %t180, label %argok45, label %arityerr44
arityerr44:
  call void @rt_arity_error(i64 3, i64 %argc, ptr @.proc.17)
  unreachable
argok45:
  %t181 = ptrtoint ptr @"clo.emit.base:code_78" to i64
  %t182 = or i64 %t181, 4
  %t183 = load i64, ptr @"scheme.base:map"
  %t184 = call fastcc i64 @"min-entry:$scheme.base$ccode$cmap"(i64 %t183, i64 2, i64 %t182, i64 %a0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t185 = call ptr @rt_alloc_words(i64 3)
  %t186 = ptrtoint ptr %t185 to i64
  store i64 ptrtoint (ptr @"emit.base:code_80" to i64), ptr %t185
  %t187 = getelementptr i64, ptr %t185, i64 1
  store i64 %a0, ptr %t187
  %t188 = getelementptr i64, ptr %t185, i64 2
  store i64 %a1, ptr %t188
  %t189 = or i64 %t186, 4
  %t190 = call ptr @rt_alloc_words(i64 3)
  %t191 = ptrtoint ptr %t190 to i64
  store i64 ptrtoint (ptr @"emit.base:code_84" to i64), ptr %t190
  %t192 = getelementptr i64, ptr %t190, i64 1
  store i64 %a0, ptr %t192
  %t193 = getelementptr i64, ptr %t190, i64 2
  store i64 %t184, ptr %t193
  %t194 = or i64 %t191, 4
  %t195 = load i64, ptr @"emit.internal:dynamic-wind"
  %t196 = musttail call fastcc i64 @"emit.internal:code:dynamic-wind"(i64 %t195, i64 3, i64 %t189, i64 %a2, i64 %t194, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t196
}

define fastcc i64 @"emit.base:code:make-hash-table"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t202 = icmp eq i64 %argc, 0
  br i1 %t202, label %argok47, label %arityerr46
arityerr46:
  call void @rt_arity_error(i64 0, i64 %argc, ptr @.proc.19)
  unreachable
argok47:
  %t203 = load i64, ptr @"emit.base:%ht-initial-buckets"
  %t204 = call i64 @rt_make_vector(i64 %t203, i64 2)
  %t205 = load i64, ptr @"scheme.base:vector"
  %t206 = call fastcc i64 @"scheme.base:code:vector"(i64 %t205, i64 3, i64 0, i64 %t204, i64 1, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t207 = call i64 @rt_make_hash_table(i64 %t206)
  ret i64 %t207
}

define fastcc i64 @"emit.base:code:make-eq-hash-table"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t211 = icmp eq i64 %argc, 0
  br i1 %t211, label %argok49, label %arityerr48
arityerr48:
  call void @rt_arity_error(i64 0, i64 %argc, ptr @.proc.21)
  unreachable
argok49:
  %t212 = load i64, ptr @"emit.base:%ht-initial-buckets"
  %t213 = call i64 @rt_make_vector(i64 %t212, i64 2)
  %t214 = load i64, ptr @"scheme.base:vector"
  %t215 = call fastcc i64 @"scheme.base:code:vector"(i64 %t214, i64 3, i64 0, i64 %t213, i64 257, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t216 = call i64 @rt_make_hash_table(i64 %t215)
  ret i64 %t216
}

define fastcc i64 @"emit.base:code:hash-table?"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t220 = icmp eq i64 %argc, 1
  br i1 %t220, label %argok51, label %arityerr50
arityerr50:
  call void @rt_arity_error(i64 1, i64 %argc, ptr @.proc.23)
  unreachable
argok51:
  %t221 = call i64 @rt_hash_table_p(i64 %a0)
  ret i64 %t221
}

define fastcc i64 @"emit.base:code:%ht-count"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t225 = icmp eq i64 %argc, 1
  br i1 %t225, label %argok53, label %arityerr52
arityerr52:
  call void @rt_arity_error(i64 1, i64 %argc, ptr @.proc.25)
  unreachable
argok53:
  %t226 = call i64 @rt_hash_table_spine(i64 %a0)
  %t227 = call i64 @rt_vector_ref(i64 %t226, i64 0)
  ret i64 %t227
}

define fastcc i64 @"emit.base:code:%ht-buckets"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t231 = icmp eq i64 %argc, 1
  br i1 %t231, label %argok55, label %arityerr54
arityerr54:
  call void @rt_arity_error(i64 1, i64 %argc, ptr @.proc.27)
  unreachable
argok55:
  %t232 = call i64 @rt_hash_table_spine(i64 %a0)
  %t233 = call i64 @rt_vector_ref(i64 %t232, i64 8)
  ret i64 %t233
}

define fastcc i64 @"emit.base:code:%ht-identity?"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t237 = icmp eq i64 %argc, 1
  br i1 %t237, label %argok57, label %arityerr56
arityerr56:
  call void @rt_arity_error(i64 1, i64 %argc, ptr @.proc.29)
  unreachable
argok57:
  %t238 = call i64 @rt_hash_table_spine(i64 %a0)
  %t239 = call i64 @rt_vector_ref(i64 %t238, i64 16)
  ret i64 %t239
}

define fastcc i64 @"emit.base:code:%ht-set-count!"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t243 = icmp eq i64 %argc, 2
  br i1 %t243, label %argok59, label %arityerr58
arityerr58:
  call void @rt_arity_error(i64 2, i64 %argc, ptr @.proc.31)
  unreachable
argok59:
  %t244 = call i64 @rt_hash_table_spine(i64 %a0)
  %t245 = call i64 @rt_vector_set(i64 %t244, i64 0, i64 %a1)
  ret i64 %t245
}

define fastcc i64 @"emit.base:code:%ht-set-buckets!"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t249 = icmp eq i64 %argc, 2
  br i1 %t249, label %argok61, label %arityerr60
arityerr60:
  call void @rt_arity_error(i64 2, i64 %argc, ptr @.proc.33)
  unreachable
argok61:
  %t250 = call i64 @rt_hash_table_spine(i64 %a0)
  %t251 = call i64 @rt_vector_set(i64 %t250, i64 8, i64 %a1)
  ret i64 %t251
}

define fastcc i64 @"emit.base:code:%ht-hash"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t255 = icmp eq i64 %argc, 2
  br i1 %t255, label %argok63, label %arityerr62
arityerr62:
  call void @rt_arity_error(i64 2, i64 %argc, ptr @.proc.35)
  unreachable
argok63:
  %t256 = load i64, ptr @"emit.base:%ht-identity?"
  call void @rt_check_callable(i64 %t256)
  %t257 = and i64 %t256, -8
  %t258 = inttoptr i64 %t257 to ptr
  %t259 = load i64, ptr %t258
  %t260 = inttoptr i64 %t259 to ptr
  %t261 = call fastcc i64%t260(i64 %t256, i64 1, i64 %a0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t262 = icmp ne i64 %t261, 1
  br i1 %t262, label %then64, label %else65
then64:
  %t263 = call i64 @rt_eq_hash(i64 %a1)
  ret i64 %t263
else65:
  %t264 = call i64 @rt_hash(i64 %a1)
  ret i64 %t264
}

define fastcc i64 @"emit.base:code:%ht-key=?"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t268 = icmp eq i64 %argc, 3
  br i1 %t268, label %argok67, label %arityerr66
arityerr66:
  call void @rt_arity_error(i64 3, i64 %argc, ptr @.proc.37)
  unreachable
argok67:
  %t269 = load i64, ptr @"emit.base:%ht-identity?"
  call void @rt_check_callable(i64 %t269)
  %t270 = and i64 %t269, -8
  %t271 = inttoptr i64 %t270 to ptr
  %t272 = load i64, ptr %t271
  %t273 = inttoptr i64 %t272 to ptr
  %t274 = call fastcc i64%t273(i64 %t269, i64 1, i64 %a0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t275 = icmp ne i64 %t274, 1
  br i1 %t275, label %then68, label %else69
then68:
  %t276 = call i64 @rt_eq_p(i64 %a1, i64 %a2)
  ret i64 %t276
else69:
  %t277 = call i64 @rt_equal(i64 %a1, i64 %a2)
  ret i64 %t277
}

define fastcc i64 @"emit.base:code:%ht-index"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t281 = icmp eq i64 %argc, 3
  br i1 %t281, label %argok71, label %arityerr70
arityerr70:
  call void @rt_arity_error(i64 3, i64 %argc, ptr @.proc.39)
  unreachable
argok71:
  %t282 = load i64, ptr @"emit.base:%ht-hash"
  call void @rt_check_callable(i64 %t282)
  %t283 = and i64 %t282, -8
  %t284 = inttoptr i64 %t283 to ptr
  %t285 = load i64, ptr %t284
  %t286 = inttoptr i64 %t285 to ptr
  %t287 = call fastcc i64%t286(i64 %t282, i64 2, i64 %a0, i64 %a1, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t288 = call i64 @rt_remainder(i64 %t287, i64 %a2)
  ret i64 %t288
}

define fastcc i64 @"emit.base:code:%ht-assoc"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t292 = icmp eq i64 %argc, 3
  br i1 %t292, label %argok73, label %arityerr72
arityerr72:
  call void @rt_arity_error(i64 3, i64 %argc, ptr @.proc.41)
  unreachable
argok73:
  %t293 = call i64 @rt_null_p(i64 %a2)
  %t294 = icmp ne i64 %t293, 1
  br i1 %t294, label %then74, label %else75
then74:
  ret i64 1
else75:
  %t295 = call i64 @rt_car(i64 %a2)
  %t296 = call i64 @rt_car(i64 %t295)
  %t297 = load i64, ptr @"emit.base:%ht-key=?"
  call void @rt_check_callable(i64 %t297)
  %t298 = and i64 %t297, -8
  %t299 = inttoptr i64 %t298 to ptr
  %t300 = load i64, ptr %t299
  %t301 = inttoptr i64 %t300 to ptr
  %t302 = call fastcc i64%t301(i64 %t297, i64 3, i64 %a0, i64 %a1, i64 %t296, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t303 = icmp ne i64 %t302, 1
  br i1 %t303, label %then76, label %else77
then76:
  %t304 = call i64 @rt_car(i64 %a2)
  ret i64 %t304
else77:
  %t305 = call i64 @rt_cdr(i64 %a2)
  %t306 = load i64, ptr @"emit.base:%ht-assoc"
  call void @rt_check_callable(i64 %t306)
  %t307 = and i64 %t306, -8
  %t308 = inttoptr i64 %t307 to ptr
  %t309 = load i64, ptr %t308
  %t310 = inttoptr i64 %t309 to ptr
  %t311 = musttail call fastcc i64 %t310(i64 %t306, i64 3, i64 %a0, i64 %a1, i64 %t305, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t311
}

define fastcc i64 @"emit.base:code:%ht-remove"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t315 = icmp eq i64 %argc, 3
  br i1 %t315, label %argok79, label %arityerr78
arityerr78:
  call void @rt_arity_error(i64 3, i64 %argc, ptr @.proc.43)
  unreachable
argok79:
  %t316 = call i64 @rt_null_p(i64 %a2)
  %t317 = icmp ne i64 %t316, 1
  br i1 %t317, label %then80, label %else81
then80:
  ret i64 2
else81:
  %t318 = call i64 @rt_car(i64 %a2)
  %t319 = call i64 @rt_car(i64 %t318)
  %t320 = load i64, ptr @"emit.base:%ht-key=?"
  call void @rt_check_callable(i64 %t320)
  %t321 = and i64 %t320, -8
  %t322 = inttoptr i64 %t321 to ptr
  %t323 = load i64, ptr %t322
  %t324 = inttoptr i64 %t323 to ptr
  %t325 = call fastcc i64%t324(i64 %t320, i64 3, i64 %a0, i64 %a1, i64 %t319, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t326 = icmp ne i64 %t325, 1
  br i1 %t326, label %then82, label %else83
then82:
  %t327 = call i64 @rt_cdr(i64 %a2)
  ret i64 %t327
else83:
  %t328 = call i64 @rt_car(i64 %a2)
  %t329 = call i64 @rt_cdr(i64 %a2)
  %t330 = load i64, ptr @"emit.base:%ht-remove"
  call void @rt_check_callable(i64 %t330)
  %t331 = and i64 %t330, -8
  %t332 = inttoptr i64 %t331 to ptr
  %t333 = load i64, ptr %t332
  %t334 = inttoptr i64 %t333 to ptr
  %t335 = call fastcc i64%t334(i64 %t330, i64 3, i64 %a0, i64 %a1, i64 %t329, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t336 = call i64 @rt_cons(i64 %t328, i64 %t335)
  ret i64 %t336
}

define fastcc i64 @"emit.base:code:hash-table-ref/default"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t340 = icmp eq i64 %argc, 3
  br i1 %t340, label %argok85, label %arityerr84
arityerr84:
  call void @rt_arity_error(i64 3, i64 %argc, ptr @.proc.45)
  unreachable
argok85:
  %t341 = load i64, ptr @"emit.base:%ht-buckets"
  call void @rt_check_callable(i64 %t341)
  %t342 = and i64 %t341, -8
  %t343 = inttoptr i64 %t342 to ptr
  %t344 = load i64, ptr %t343
  %t345 = inttoptr i64 %t344 to ptr
  %t346 = call fastcc i64%t345(i64 %t341, i64 1, i64 %a0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t347 = call i64 @rt_vector_length(i64 %t346)
  %t348 = load i64, ptr @"emit.base:%ht-index"
  call void @rt_check_callable(i64 %t348)
  %t349 = and i64 %t348, -8
  %t350 = inttoptr i64 %t349 to ptr
  %t351 = load i64, ptr %t350
  %t352 = inttoptr i64 %t351 to ptr
  %t353 = call fastcc i64%t352(i64 %t348, i64 3, i64 %a0, i64 %a1, i64 %t347, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t354 = call i64 @rt_vector_ref(i64 %t346, i64 %t353)
  %t355 = load i64, ptr @"emit.base:%ht-assoc"
  call void @rt_check_callable(i64 %t355)
  %t356 = and i64 %t355, -8
  %t357 = inttoptr i64 %t356 to ptr
  %t358 = load i64, ptr %t357
  %t359 = inttoptr i64 %t358 to ptr
  %t360 = call fastcc i64%t359(i64 %t355, i64 3, i64 %a0, i64 %a1, i64 %t354, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t361 = icmp ne i64 %t360, 1
  br i1 %t361, label %then86, label %else87
then86:
  %t362 = call i64 @rt_cdr(i64 %t360)
  ret i64 %t362
else87:
  ret i64 %a2
}

define fastcc i64 @"emit.base:code:hash-table-contains?"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t366 = icmp eq i64 %argc, 2
  br i1 %t366, label %argok89, label %arityerr88
arityerr88:
  call void @rt_arity_error(i64 2, i64 %argc, ptr @.proc.47)
  unreachable
argok89:
  %t367 = load i64, ptr @"emit.base:%ht-buckets"
  call void @rt_check_callable(i64 %t367)
  %t368 = and i64 %t367, -8
  %t369 = inttoptr i64 %t368 to ptr
  %t370 = load i64, ptr %t369
  %t371 = inttoptr i64 %t370 to ptr
  %t372 = call fastcc i64%t371(i64 %t367, i64 1, i64 %a0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t373 = call i64 @rt_vector_length(i64 %t372)
  %t374 = load i64, ptr @"emit.base:%ht-index"
  call void @rt_check_callable(i64 %t374)
  %t375 = and i64 %t374, -8
  %t376 = inttoptr i64 %t375 to ptr
  %t377 = load i64, ptr %t376
  %t378 = inttoptr i64 %t377 to ptr
  %t379 = call fastcc i64%t378(i64 %t374, i64 3, i64 %a0, i64 %a1, i64 %t373, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t380 = call i64 @rt_vector_ref(i64 %t372, i64 %t379)
  %t381 = load i64, ptr @"emit.base:%ht-assoc"
  call void @rt_check_callable(i64 %t381)
  %t382 = and i64 %t381, -8
  %t383 = inttoptr i64 %t382 to ptr
  %t384 = load i64, ptr %t383
  %t385 = inttoptr i64 %t384 to ptr
  %t386 = call fastcc i64%t385(i64 %t381, i64 3, i64 %a0, i64 %a1, i64 %t380, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t387 = icmp ne i64 %t386, 1
  br i1 %t387, label %then90, label %else91
then90:
  ret i64 257
else91:
  ret i64 1
}

define fastcc i64 @"emit.base:code:hash-table-ref"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t391 = icmp eq i64 %argc, 2
  br i1 %t391, label %argok93, label %arityerr92
arityerr92:
  call void @rt_arity_error(i64 2, i64 %argc, ptr @.proc.49)
  unreachable
argok93:
  %t392 = load i64, ptr @"emit.base:%ht-buckets"
  call void @rt_check_callable(i64 %t392)
  %t393 = and i64 %t392, -8
  %t394 = inttoptr i64 %t393 to ptr
  %t395 = load i64, ptr %t394
  %t396 = inttoptr i64 %t395 to ptr
  %t397 = call fastcc i64%t396(i64 %t392, i64 1, i64 %a0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t398 = call i64 @rt_vector_length(i64 %t397)
  %t399 = load i64, ptr @"emit.base:%ht-index"
  call void @rt_check_callable(i64 %t399)
  %t400 = and i64 %t399, -8
  %t401 = inttoptr i64 %t400 to ptr
  %t402 = load i64, ptr %t401
  %t403 = inttoptr i64 %t402 to ptr
  %t404 = call fastcc i64%t403(i64 %t399, i64 3, i64 %a0, i64 %a1, i64 %t398, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t405 = call i64 @rt_vector_ref(i64 %t397, i64 %t404)
  %t406 = load i64, ptr @"emit.base:%ht-assoc"
  call void @rt_check_callable(i64 %t406)
  %t407 = and i64 %t406, -8
  %t408 = inttoptr i64 %t407 to ptr
  %t409 = load i64, ptr %t408
  %t410 = inttoptr i64 %t409 to ptr
  %t411 = call fastcc i64%t410(i64 %t406, i64 3, i64 %a0, i64 %a1, i64 %t405, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t412 = icmp ne i64 %t411, 1
  br i1 %t412, label %then94, label %else95
then94:
  %t413 = call i64 @rt_cdr(i64 %t411)
  ret i64 %t413
else95:
  %t414 = ptrtoint ptr @.str.obj.51 to i64
  %t415 = or i64 %t414, 7
  %t416 = load i64, ptr @"scheme.base:error"
  %t417 = musttail call fastcc i64 @"scheme.base:code:error"(i64 %t416, i64 2, i64 %t415, i64 %a1, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t417
}

define fastcc i64 @"emit.base:code:hash-table-set!"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t421 = icmp eq i64 %argc, 3
  br i1 %t421, label %argok97, label %arityerr96
arityerr96:
  call void @rt_arity_error(i64 3, i64 %argc, ptr @.proc.53)
  unreachable
argok97:
  %t422 = load i64, ptr @"emit.base:%ht-buckets"
  call void @rt_check_callable(i64 %t422)
  %t423 = and i64 %t422, -8
  %t424 = inttoptr i64 %t423 to ptr
  %t425 = load i64, ptr %t424
  %t426 = inttoptr i64 %t425 to ptr
  %t427 = call fastcc i64%t426(i64 %t422, i64 1, i64 %a0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t428 = call i64 @rt_vector_length(i64 %t427)
  %t429 = load i64, ptr @"emit.base:%ht-index"
  call void @rt_check_callable(i64 %t429)
  %t430 = and i64 %t429, -8
  %t431 = inttoptr i64 %t430 to ptr
  %t432 = load i64, ptr %t431
  %t433 = inttoptr i64 %t432 to ptr
  %t434 = call fastcc i64%t433(i64 %t429, i64 3, i64 %a0, i64 %a1, i64 %t428, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t435 = call i64 @rt_vector_ref(i64 %t427, i64 %t434)
  %t436 = load i64, ptr @"emit.base:%ht-assoc"
  call void @rt_check_callable(i64 %t436)
  %t437 = and i64 %t436, -8
  %t438 = inttoptr i64 %t437 to ptr
  %t439 = load i64, ptr %t438
  %t440 = inttoptr i64 %t439 to ptr
  %t441 = call fastcc i64%t440(i64 %t436, i64 3, i64 %a0, i64 %a1, i64 %t435, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t442 = call i64 @rt_cons(i64 %a1, i64 %a2)
  %t443 = icmp ne i64 %t441, 1
  br i1 %t443, label %then98, label %else99
then98:
  %t444 = load i64, ptr @"emit.base:%ht-remove"
  call void @rt_check_callable(i64 %t444)
  %t445 = and i64 %t444, -8
  %t446 = inttoptr i64 %t445 to ptr
  %t447 = load i64, ptr %t446
  %t448 = inttoptr i64 %t447 to ptr
  %t449 = call fastcc i64%t448(i64 %t444, i64 3, i64 %a0, i64 %a1, i64 %t435, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  br label %merge100
else99:
  br label %merge100
merge100:
  %t450 = phi i64 [ %t449, %then98 ], [ %t435, %else99 ]
  %t451 = call i64 @rt_cons(i64 %t442, i64 %t450)
  %t452 = call i64 @rt_vector_set(i64 %t427, i64 %t434, i64 %t451)
  %t453 = icmp ne i64 %t441, 1
  br i1 %t453, label %then101, label %else102
then101:
  ret i64 1
else102:
  %t454 = load i64, ptr @"emit.base:%ht-count"
  call void @rt_check_callable(i64 %t454)
  %t455 = and i64 %t454, -8
  %t456 = inttoptr i64 %t455 to ptr
  %t457 = load i64, ptr %t456
  %t458 = inttoptr i64 %t457 to ptr
  %t459 = call fastcc i64%t458(i64 %t454, i64 1, i64 %a0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t460 = or i64 %t459, 8
  %t461 = and i64 %t460, 7
  %t462 = icmp eq i64 %t461, 0
  br i1 %t462, label %fixfast103, label %fixslow104
fixfast103:
  %t463 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %t459, i64 8)
  %t464 = extractvalue {i64, i1} %t463, 0
  %t465 = extractvalue {i64, i1} %t463, 1
  br i1 %t465, label %fixslow104, label %fixmerge105
fixslow104:
  %t466 = call i64 @rt_add(i64 %t459, i64 8)
  br label %fixmerge105
fixmerge105:
  %t467 = phi i64 [ %t464, %fixfast103 ], [ %t466, %fixslow104 ]
  %t468 = load i64, ptr @"emit.base:%ht-set-count!"
  call void @rt_check_callable(i64 %t468)
  %t469 = and i64 %t468, -8
  %t470 = inttoptr i64 %t469 to ptr
  %t471 = load i64, ptr %t470
  %t472 = inttoptr i64 %t471 to ptr
  %t473 = call fastcc i64%t472(i64 %t468, i64 2, i64 %a0, i64 %t467, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t474 = load i64, ptr @"emit.base:%ht-count"
  call void @rt_check_callable(i64 %t474)
  %t475 = and i64 %t474, -8
  %t476 = inttoptr i64 %t475 to ptr
  %t477 = load i64, ptr %t476
  %t478 = inttoptr i64 %t477 to ptr
  %t479 = call fastcc i64%t478(i64 %t474, i64 1, i64 %a0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t480 = load i64, ptr @"emit.base:%ht-load-factor"
  %t481 = or i64 %t480, %t428
  %t482 = and i64 %t481, 7
  %t483 = icmp eq i64 %t482, 0
  br i1 %t483, label %fixfast106, label %fixslow107
fixfast106:
  %t484 = ashr i64 %t480, 3
  %t485 = call {i64, i1} @llvm.smul.with.overflow.i64(i64 %t484, i64 %t428)
  %t486 = extractvalue {i64, i1} %t485, 0
  %t487 = extractvalue {i64, i1} %t485, 1
  br i1 %t487, label %fixslow107, label %fixmerge108
fixslow107:
  %t488 = call i64 @rt_mul(i64 %t480, i64 %t428)
  br label %fixmerge108
fixmerge108:
  %t489 = phi i64 [ %t486, %fixfast106 ], [ %t488, %fixslow107 ]
  %t490 = or i64 %t489, %t479
  %t491 = and i64 %t490, 7
  %t492 = icmp eq i64 %t491, 0
  br i1 %t492, label %fixfast109, label %fixslow110
fixfast109:
  %t493 = icmp slt i64 %t489, %t479
  %t494 = select i1 %t493, i64 257, i64 1
  br label %fixmerge111
fixslow110:
  %t495 = call i64 @rt_lt(i64 %t489, i64 %t479)
  br label %fixmerge111
fixmerge111:
  %t496 = phi i64 [ %t494, %fixfast109 ], [ %t495, %fixslow110 ]
  %t497 = icmp ne i64 %t496, 1
  br i1 %t497, label %then112, label %else113
then112:
  %t498 = load i64, ptr @"emit.base:%ht-grow!"
  call void @rt_check_callable(i64 %t498)
  %t499 = and i64 %t498, -8
  %t500 = inttoptr i64 %t499 to ptr
  %t501 = load i64, ptr %t500
  %t502 = inttoptr i64 %t501 to ptr
  %t503 = musttail call fastcc i64 %t502(i64 %t498, i64 1, i64 %a0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t503
else113:
  ret i64 1
}

define fastcc i64 @"emit.base:code:hash-table-delete!"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t507 = icmp eq i64 %argc, 2
  br i1 %t507, label %argok115, label %arityerr114
arityerr114:
  call void @rt_arity_error(i64 2, i64 %argc, ptr @.proc.55)
  unreachable
argok115:
  %t508 = load i64, ptr @"emit.base:%ht-buckets"
  call void @rt_check_callable(i64 %t508)
  %t509 = and i64 %t508, -8
  %t510 = inttoptr i64 %t509 to ptr
  %t511 = load i64, ptr %t510
  %t512 = inttoptr i64 %t511 to ptr
  %t513 = call fastcc i64%t512(i64 %t508, i64 1, i64 %a0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t514 = call i64 @rt_vector_length(i64 %t513)
  %t515 = load i64, ptr @"emit.base:%ht-index"
  call void @rt_check_callable(i64 %t515)
  %t516 = and i64 %t515, -8
  %t517 = inttoptr i64 %t516 to ptr
  %t518 = load i64, ptr %t517
  %t519 = inttoptr i64 %t518 to ptr
  %t520 = call fastcc i64%t519(i64 %t515, i64 3, i64 %a0, i64 %a1, i64 %t514, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t521 = call i64 @rt_vector_ref(i64 %t513, i64 %t520)
  %t522 = load i64, ptr @"emit.base:%ht-assoc"
  call void @rt_check_callable(i64 %t522)
  %t523 = and i64 %t522, -8
  %t524 = inttoptr i64 %t523 to ptr
  %t525 = load i64, ptr %t524
  %t526 = inttoptr i64 %t525 to ptr
  %t527 = call fastcc i64%t526(i64 %t522, i64 3, i64 %a0, i64 %a1, i64 %t521, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t528 = icmp ne i64 %t527, 1
  br i1 %t528, label %then116, label %else117
then116:
  %t529 = load i64, ptr @"emit.base:%ht-remove"
  call void @rt_check_callable(i64 %t529)
  %t530 = and i64 %t529, -8
  %t531 = inttoptr i64 %t530 to ptr
  %t532 = load i64, ptr %t531
  %t533 = inttoptr i64 %t532 to ptr
  %t534 = call fastcc i64%t533(i64 %t529, i64 3, i64 %a0, i64 %a1, i64 %t521, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t535 = call i64 @rt_vector_set(i64 %t513, i64 %t520, i64 %t534)
  %t536 = load i64, ptr @"emit.base:%ht-count"
  call void @rt_check_callable(i64 %t536)
  %t537 = and i64 %t536, -8
  %t538 = inttoptr i64 %t537 to ptr
  %t539 = load i64, ptr %t538
  %t540 = inttoptr i64 %t539 to ptr
  %t541 = call fastcc i64%t540(i64 %t536, i64 1, i64 %a0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t542 = or i64 %t541, 8
  %t543 = and i64 %t542, 7
  %t544 = icmp eq i64 %t543, 0
  br i1 %t544, label %fixfast118, label %fixslow119
fixfast118:
  %t545 = call {i64, i1} @llvm.ssub.with.overflow.i64(i64 %t541, i64 8)
  %t546 = extractvalue {i64, i1} %t545, 0
  %t547 = extractvalue {i64, i1} %t545, 1
  br i1 %t547, label %fixslow119, label %fixmerge120
fixslow119:
  %t548 = call i64 @rt_sub(i64 %t541, i64 8)
  br label %fixmerge120
fixmerge120:
  %t549 = phi i64 [ %t546, %fixfast118 ], [ %t548, %fixslow119 ]
  %t550 = load i64, ptr @"emit.base:%ht-set-count!"
  call void @rt_check_callable(i64 %t550)
  %t551 = and i64 %t550, -8
  %t552 = inttoptr i64 %t551 to ptr
  %t553 = load i64, ptr %t552
  %t554 = inttoptr i64 %t553 to ptr
  %t555 = musttail call fastcc i64 %t554(i64 %t550, i64 2, i64 %a0, i64 %t549, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t555
else117:
  ret i64 1
}

define fastcc i64 @"emit.base:code_172"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t559 = icmp eq i64 %argc, 1
  br i1 %t559, label %argok122, label %arityerr121
arityerr121:
  call void @rt_arity_error(i64 1, i64 %argc, ptr @.proc.57)
  unreachable
argok122:
  %t560 = call i64 @rt_null_p(i64 %a0)
  %t561 = icmp ne i64 %t560, 1
  br i1 %t561, label %then123, label %else124
then123:
  ret i64 1
else124:
  %t562 = call i64 @rt_car(i64 %a0)
  %t563 = and i64 %self, -8
  %t564 = inttoptr i64 %t563 to ptr
  %t565 = getelementptr i64, ptr %t564, i64 1
  %t566 = load i64, ptr %t565
  %t567 = call i64 @rt_car(i64 %t562)
  %t568 = and i64 %self, -8
  %t569 = inttoptr i64 %t568 to ptr
  %t570 = getelementptr i64, ptr %t569, i64 2
  %t571 = load i64, ptr %t570
  %t572 = load i64, ptr @"emit.base:%ht-index"
  call void @rt_check_callable(i64 %t572)
  %t573 = and i64 %t572, -8
  %t574 = inttoptr i64 %t573 to ptr
  %t575 = load i64, ptr %t574
  %t576 = inttoptr i64 %t575 to ptr
  %t577 = call fastcc i64%t576(i64 %t572, i64 3, i64 %t566, i64 %t567, i64 %t571, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t578 = and i64 %self, -8
  %t579 = inttoptr i64 %t578 to ptr
  %t580 = getelementptr i64, ptr %t579, i64 3
  %t581 = load i64, ptr %t580
  %t582 = and i64 %self, -8
  %t583 = inttoptr i64 %t582 to ptr
  %t584 = getelementptr i64, ptr %t583, i64 3
  %t585 = load i64, ptr %t584
  %t586 = call i64 @rt_vector_ref(i64 %t585, i64 %t577)
  %t587 = call i64 @rt_cons(i64 %t562, i64 %t586)
  %t588 = call i64 @rt_vector_set(i64 %t581, i64 %t577, i64 %t587)
  %t589 = call i64 @rt_cdr(i64 %a0)
  %t590 = musttail call fastcc i64 @"emit.base:code_172"(i64 %self, i64 1, i64 %t589, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t590
}

define fastcc i64 @"emit.base:code_170"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t591 = icmp eq i64 %argc, 1
  br i1 %t591, label %argok126, label %arityerr125
arityerr125:
  call void @rt_arity_error(i64 1, i64 %argc, ptr @.proc.59)
  unreachable
argok126:
  %t592 = and i64 %self, -8
  %t593 = inttoptr i64 %t592 to ptr
  %t594 = getelementptr i64, ptr %t593, i64 1
  %t595 = load i64, ptr %t594
  %t596 = call i64 @rt_vector_length(i64 %t595)
  %t597 = or i64 %a0, %t596
  %t598 = and i64 %t597, 7
  %t599 = icmp eq i64 %t598, 0
  br i1 %t599, label %fixfast127, label %fixslow128
fixfast127:
  %t600 = icmp slt i64 %a0, %t596
  %t601 = select i1 %t600, i64 257, i64 1
  br label %fixmerge129
fixslow128:
  %t602 = call i64 @rt_lt(i64 %a0, i64 %t596)
  br label %fixmerge129
fixmerge129:
  %t603 = phi i64 [ %t601, %fixfast127 ], [ %t602, %fixslow128 ]
  %t604 = icmp ne i64 %t603, 1
  br i1 %t604, label %then130, label %else131
then130:
  %t605 = call ptr @rt_alloc_words(i64 5)
  %t606 = ptrtoint ptr %t605 to i64
  store i64 ptrtoint (ptr @"emit.base:code_172" to i64), ptr %t605
  %t607 = or i64 %t606, 4
  %t608 = and i64 %self, -8
  %t609 = inttoptr i64 %t608 to ptr
  %t610 = getelementptr i64, ptr %t609, i64 2
  %t611 = load i64, ptr %t610
  %t612 = getelementptr i64, ptr %t605, i64 1
  store i64 %t611, ptr %t612
  %t613 = and i64 %self, -8
  %t614 = inttoptr i64 %t613 to ptr
  %t615 = getelementptr i64, ptr %t614, i64 3
  %t616 = load i64, ptr %t615
  %t617 = getelementptr i64, ptr %t605, i64 2
  store i64 %t616, ptr %t617
  %t618 = and i64 %self, -8
  %t619 = inttoptr i64 %t618 to ptr
  %t620 = getelementptr i64, ptr %t619, i64 4
  %t621 = load i64, ptr %t620
  %t622 = getelementptr i64, ptr %t605, i64 3
  store i64 %t621, ptr %t622
  %t623 = getelementptr i64, ptr %t605, i64 4
  store i64 %t607, ptr %t623
  %t624 = and i64 %self, -8
  %t625 = inttoptr i64 %t624 to ptr
  %t626 = getelementptr i64, ptr %t625, i64 1
  %t627 = load i64, ptr %t626
  %t628 = call i64 @rt_vector_ref(i64 %t627, i64 %a0)
  %t629 = call fastcc i64 @"emit.base:code_172"(i64 %t607, i64 1, i64 %t628, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t630 = or i64 %a0, 8
  %t631 = and i64 %t630, 7
  %t632 = icmp eq i64 %t631, 0
  br i1 %t632, label %fixfast132, label %fixslow133
fixfast132:
  %t633 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %a0, i64 8)
  %t634 = extractvalue {i64, i1} %t633, 0
  %t635 = extractvalue {i64, i1} %t633, 1
  br i1 %t635, label %fixslow133, label %fixmerge134
fixslow133:
  %t636 = call i64 @rt_add(i64 %a0, i64 8)
  br label %fixmerge134
fixmerge134:
  %t637 = phi i64 [ %t634, %fixfast132 ], [ %t636, %fixslow133 ]
  %t638 = musttail call fastcc i64 @"emit.base:code_170"(i64 %self, i64 1, i64 %t637, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t638
else131:
  ret i64 1
}

define fastcc i64 @"emit.base:code:%ht-grow!"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t639 = icmp eq i64 %argc, 1
  br i1 %t639, label %argok136, label %arityerr135
arityerr135:
  call void @rt_arity_error(i64 1, i64 %argc, ptr @.proc.61)
  unreachable
argok136:
  %t640 = load i64, ptr @"emit.base:%ht-buckets"
  call void @rt_check_callable(i64 %t640)
  %t641 = and i64 %t640, -8
  %t642 = inttoptr i64 %t641 to ptr
  %t643 = load i64, ptr %t642
  %t644 = inttoptr i64 %t643 to ptr
  %t645 = call fastcc i64%t644(i64 %t640, i64 1, i64 %a0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t646 = call i64 @rt_vector_length(i64 %t645)
  %t647 = or i64 16, %t646
  %t648 = and i64 %t647, 7
  %t649 = icmp eq i64 %t648, 0
  br i1 %t649, label %fixfast137, label %fixslow138
fixfast137:
  %t650 = ashr i64 16, 3
  %t651 = call {i64, i1} @llvm.smul.with.overflow.i64(i64 %t650, i64 %t646)
  %t652 = extractvalue {i64, i1} %t651, 0
  %t653 = extractvalue {i64, i1} %t651, 1
  br i1 %t653, label %fixslow138, label %fixmerge139
fixslow138:
  %t654 = call i64 @rt_mul(i64 16, i64 %t646)
  br label %fixmerge139
fixmerge139:
  %t655 = phi i64 [ %t652, %fixfast137 ], [ %t654, %fixslow138 ]
  %t656 = call i64 @rt_make_vector(i64 %t655, i64 2)
  %t657 = call ptr @rt_alloc_words(i64 6)
  %t658 = ptrtoint ptr %t657 to i64
  store i64 ptrtoint (ptr @"emit.base:code_170" to i64), ptr %t657
  %t659 = or i64 %t658, 4
  %t660 = getelementptr i64, ptr %t657, i64 1
  store i64 %t645, ptr %t660
  %t661 = getelementptr i64, ptr %t657, i64 2
  store i64 %a0, ptr %t661
  %t662 = getelementptr i64, ptr %t657, i64 3
  store i64 %t655, ptr %t662
  %t663 = getelementptr i64, ptr %t657, i64 4
  store i64 %t656, ptr %t663
  %t664 = getelementptr i64, ptr %t657, i64 5
  store i64 %t659, ptr %t664
  %t665 = call fastcc i64 @"emit.base:code_170"(i64 %t659, i64 1, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t666 = load i64, ptr @"emit.base:%ht-set-buckets!"
  call void @rt_check_callable(i64 %t666)
  %t667 = and i64 %t666, -8
  %t668 = inttoptr i64 %t667 to ptr
  %t669 = load i64, ptr %t668
  %t670 = inttoptr i64 %t669 to ptr
  %t671 = musttail call fastcc i64 %t670(i64 %t666, i64 2, i64 %a0, i64 %t656, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t671
}

define fastcc i64 @"emit.base:code:hash-table-size"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t675 = icmp eq i64 %argc, 1
  br i1 %t675, label %argok141, label %arityerr140
arityerr140:
  call void @rt_arity_error(i64 1, i64 %argc, ptr @.proc.63)
  unreachable
argok141:
  %t676 = load i64, ptr @"emit.base:%ht-count"
  call void @rt_check_callable(i64 %t676)
  %t677 = and i64 %t676, -8
  %t678 = inttoptr i64 %t677 to ptr
  %t679 = load i64, ptr %t678
  %t680 = inttoptr i64 %t679 to ptr
  %t681 = musttail call fastcc i64 %t680(i64 %t676, i64 1, i64 %a0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t681
}

define fastcc i64 @"emit.base:code:%ht-fold-buckets"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t685 = icmp eq i64 %argc, 2
  br i1 %t685, label %argok143, label %arityerr142
arityerr142:
  call void @rt_arity_error(i64 2, i64 %argc, ptr @.proc.65)
  unreachable
argok143:
  %t686 = call i64 @rt_null_p(i64 %a0)
  %t687 = icmp ne i64 %t686, 1
  br i1 %t687, label %then144, label %else145
then144:
  ret i64 %a1
else145:
  %t688 = call i64 @rt_car(i64 %a0)
  %t689 = call i64 @rt_car(i64 %t688)
  %t690 = call i64 @rt_car(i64 %a0)
  %t691 = call i64 @rt_cdr(i64 %t690)
  %t692 = call i64 @rt_cons(i64 %t689, i64 %t691)
  %t693 = call i64 @rt_cdr(i64 %a0)
  %t694 = load i64, ptr @"emit.base:%ht-fold-buckets"
  call void @rt_check_callable(i64 %t694)
  %t695 = and i64 %t694, -8
  %t696 = inttoptr i64 %t695 to ptr
  %t697 = load i64, ptr %t696
  %t698 = inttoptr i64 %t697 to ptr
  %t699 = call fastcc i64%t698(i64 %t694, i64 2, i64 %t693, i64 %a1, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t700 = call i64 @rt_cons(i64 %t692, i64 %t699)
  ret i64 %t700
}

define fastcc i64 @"emit.base:code_187"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t704 = icmp eq i64 %argc, 2
  br i1 %t704, label %argok147, label %arityerr146
arityerr146:
  call void @rt_arity_error(i64 2, i64 %argc, ptr @.proc.67)
  unreachable
argok147:
  %t705 = and i64 %self, -8
  %t706 = inttoptr i64 %t705 to ptr
  %t707 = getelementptr i64, ptr %t706, i64 1
  %t708 = load i64, ptr %t707
  %t709 = call i64 @rt_vector_length(i64 %t708)
  %t710 = or i64 %a0, %t709
  %t711 = and i64 %t710, 7
  %t712 = icmp eq i64 %t711, 0
  br i1 %t712, label %fixfast148, label %fixslow149
fixfast148:
  %t713 = icmp slt i64 %a0, %t709
  %t714 = select i1 %t713, i64 257, i64 1
  br label %fixmerge150
fixslow149:
  %t715 = call i64 @rt_lt(i64 %a0, i64 %t709)
  br label %fixmerge150
fixmerge150:
  %t716 = phi i64 [ %t714, %fixfast148 ], [ %t715, %fixslow149 ]
  %t717 = icmp ne i64 %t716, 1
  br i1 %t717, label %then151, label %else152
then151:
  %t718 = or i64 %a0, 8
  %t719 = and i64 %t718, 7
  %t720 = icmp eq i64 %t719, 0
  br i1 %t720, label %fixfast153, label %fixslow154
fixfast153:
  %t721 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %a0, i64 8)
  %t722 = extractvalue {i64, i1} %t721, 0
  %t723 = extractvalue {i64, i1} %t721, 1
  br i1 %t723, label %fixslow154, label %fixmerge155
fixslow154:
  %t724 = call i64 @rt_add(i64 %a0, i64 8)
  br label %fixmerge155
fixmerge155:
  %t725 = phi i64 [ %t722, %fixfast153 ], [ %t724, %fixslow154 ]
  %t726 = and i64 %self, -8
  %t727 = inttoptr i64 %t726 to ptr
  %t728 = getelementptr i64, ptr %t727, i64 1
  %t729 = load i64, ptr %t728
  %t730 = call i64 @rt_vector_ref(i64 %t729, i64 %a0)
  %t731 = load i64, ptr @"emit.base:%ht-fold-buckets"
  call void @rt_check_callable(i64 %t731)
  %t732 = and i64 %t731, -8
  %t733 = inttoptr i64 %t732 to ptr
  %t734 = load i64, ptr %t733
  %t735 = inttoptr i64 %t734 to ptr
  %t736 = call fastcc i64%t735(i64 %t731, i64 2, i64 %t730, i64 %a1, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t737 = musttail call fastcc i64 @"emit.base:code_187"(i64 %self, i64 2, i64 %t725, i64 %t736, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t737
else152:
  ret i64 %a1
}

define fastcc i64 @"emit.base:code:hash-table->alist"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t738 = icmp eq i64 %argc, 1
  br i1 %t738, label %argok157, label %arityerr156
arityerr156:
  call void @rt_arity_error(i64 1, i64 %argc, ptr @.proc.69)
  unreachable
argok157:
  %t739 = load i64, ptr @"emit.base:%ht-buckets"
  call void @rt_check_callable(i64 %t739)
  %t740 = and i64 %t739, -8
  %t741 = inttoptr i64 %t740 to ptr
  %t742 = load i64, ptr %t741
  %t743 = inttoptr i64 %t742 to ptr
  %t744 = call fastcc i64%t743(i64 %t739, i64 1, i64 %a0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t745 = call ptr @rt_alloc_words(i64 3)
  %t746 = ptrtoint ptr %t745 to i64
  store i64 ptrtoint (ptr @"emit.base:code_187" to i64), ptr %t745
  %t747 = or i64 %t746, 4
  %t748 = getelementptr i64, ptr %t745, i64 1
  store i64 %t744, ptr %t748
  %t749 = getelementptr i64, ptr %t745, i64 2
  store i64 %t747, ptr %t749
  %t750 = musttail call fastcc i64 @"emit.base:code_187"(i64 %t747, i64 2, i64 0, i64 2, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t750
}

define fastcc i64 @"emit.base:code_192"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t754 = icmp eq i64 %argc, 1
  br i1 %t754, label %argok159, label %arityerr158
arityerr158:
  call void @rt_arity_error(i64 1, i64 %argc, ptr null)
  unreachable
argok159:
  %t755 = call i64 @rt_car(i64 %a0)
  ret i64 %t755
}

define fastcc i64 @"emit.base:code:hash-table-keys"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t756 = icmp eq i64 %argc, 1
  br i1 %t756, label %argok161, label %arityerr160
arityerr160:
  call void @rt_arity_error(i64 1, i64 %argc, ptr @.proc.71)
  unreachable
argok161:
  %t757 = ptrtoint ptr @"clo.emit.base:code_192" to i64
  %t758 = or i64 %t757, 4
  %t759 = load i64, ptr @"emit.base:hash-table->alist"
  call void @rt_check_callable(i64 %t759)
  %t760 = and i64 %t759, -8
  %t761 = inttoptr i64 %t760 to ptr
  %t762 = load i64, ptr %t761
  %t763 = inttoptr i64 %t762 to ptr
  %t764 = call fastcc i64%t763(i64 %t759, i64 1, i64 %a0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t765 = load i64, ptr @"scheme.base:map"
  %t766 = musttail call fastcc i64 @"min-entry:$scheme.base$ccode$cmap"(i64 %t765, i64 2, i64 %t758, i64 %t764, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t766
}

define fastcc i64 @"emit.base:code_197"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t770 = icmp eq i64 %argc, 1
  br i1 %t770, label %argok163, label %arityerr162
arityerr162:
  call void @rt_arity_error(i64 1, i64 %argc, ptr null)
  unreachable
argok163:
  %t771 = call i64 @rt_cdr(i64 %a0)
  ret i64 %t771
}

define fastcc i64 @"emit.base:code:hash-table-values"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t772 = icmp eq i64 %argc, 1
  br i1 %t772, label %argok165, label %arityerr164
arityerr164:
  call void @rt_arity_error(i64 1, i64 %argc, ptr @.proc.73)
  unreachable
argok165:
  %t773 = ptrtoint ptr @"clo.emit.base:code_197" to i64
  %t774 = or i64 %t773, 4
  %t775 = load i64, ptr @"emit.base:hash-table->alist"
  call void @rt_check_callable(i64 %t775)
  %t776 = and i64 %t775, -8
  %t777 = inttoptr i64 %t776 to ptr
  %t778 = load i64, ptr %t777
  %t779 = inttoptr i64 %t778 to ptr
  %t780 = call fastcc i64%t779(i64 %t775, i64 1, i64 %a0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t781 = load i64, ptr @"scheme.base:map"
  %t782 = musttail call fastcc i64 @"min-entry:$scheme.base$ccode$cmap"(i64 %t781, i64 2, i64 %t774, i64 %t780, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t782
}

define fastcc i64 @"emit.base:code_253"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t786 = icmp eq i64 %argc, 3
  br i1 %t786, label %argok167, label %arityerr166
arityerr166:
  call void @rt_arity_error(i64 3, i64 %argc, ptr @.proc.75)
  unreachable
argok167:
  %t787 = and i64 %self, -8
  %t788 = inttoptr i64 %t787 to ptr
  %t789 = getelementptr i64, ptr %t788, i64 1
  %t790 = load i64, ptr %t789
  %t791 = or i64 %t790, %a0
  %t792 = and i64 %t791, 7
  %t793 = icmp eq i64 %t792, 0
  br i1 %t793, label %fixfast168, label %fixslow169
fixfast168:
  %t794 = icmp slt i64 %t790, %a0
  %t795 = select i1 %t794, i64 257, i64 1
  br label %fixmerge170
fixslow169:
  %t796 = call i64 @rt_lt(i64 %t790, i64 %a0)
  br label %fixmerge170
fixmerge170:
  %t797 = phi i64 [ %t795, %fixfast168 ], [ %t796, %fixslow169 ]
  %t798 = icmp ne i64 %t797, 1
  br i1 %t798, label %then171, label %else172
then171:
  br label %merge173
else172:
  %t799 = or i64 %a0, %t790
  %t800 = and i64 %t799, 7
  %t801 = icmp eq i64 %t800, 0
  br i1 %t801, label %fixfast174, label %fixslow175
fixfast174:
  %t802 = icmp eq i64 %a0, %t790
  %t803 = select i1 %t802, i64 257, i64 1
  br label %fixmerge176
fixslow175:
  %t804 = call i64 @rt_num_eq(i64 %a0, i64 %t790)
  br label %fixmerge176
fixmerge176:
  %t805 = phi i64 [ %t803, %fixfast174 ], [ %t804, %fixslow175 ]
  br label %merge173
merge173:
  %t806 = phi i64 [ 257, %then171 ], [ %t805, %fixmerge176 ]
  %t807 = icmp ne i64 %t806, 1
  br i1 %t807, label %then177, label %else178
then177:
  %t808 = and i64 %self, -8
  %t809 = inttoptr i64 %t808 to ptr
  %t810 = getelementptr i64, ptr %t809, i64 2
  %t811 = load i64, ptr %t810
  %t812 = ptrtoint ptr @.str.obj.77 to i64
  %t813 = or i64 %t812, 7
  %t814 = call i64 @rt_string_append(i64 %t811, i64 %t813)
  %t815 = load i64, ptr @"scheme.base:number->string"
  %t816 = call fastcc i64 @"min-entry:$scheme.base$ccode$cnumber->string"(i64 %t815, i64 1, i64 %a1, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t817 = call i64 @rt_string_append(i64 %t814, i64 %t816)
  %t818 = ptrtoint ptr @.str.obj.77 to i64
  %t819 = or i64 %t818, 7
  %t820 = call i64 @rt_string_append(i64 %t817, i64 %t819)
  %t821 = and i64 %self, -8
  %t822 = inttoptr i64 %t821 to ptr
  %t823 = getelementptr i64, ptr %t822, i64 1
  %t824 = load i64, ptr %t823
  %t825 = or i64 %t824, %a2
  %t826 = and i64 %t825, 7
  %t827 = icmp eq i64 %t826, 0
  br i1 %t827, label %fixfast179, label %fixslow180
fixfast179:
  %t828 = call {i64, i1} @llvm.ssub.with.overflow.i64(i64 %t824, i64 %a2)
  %t829 = extractvalue {i64, i1} %t828, 0
  %t830 = extractvalue {i64, i1} %t828, 1
  br i1 %t830, label %fixslow180, label %fixmerge181
fixslow180:
  %t831 = call i64 @rt_sub(i64 %t824, i64 %a2)
  br label %fixmerge181
fixmerge181:
  %t832 = phi i64 [ %t829, %fixfast179 ], [ %t831, %fixslow180 ]
  %t833 = or i64 %t832, 8
  %t834 = and i64 %t833, 7
  %t835 = icmp eq i64 %t834, 0
  br i1 %t835, label %fixfast182, label %fixslow183
fixfast182:
  %t836 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %t832, i64 8)
  %t837 = extractvalue {i64, i1} %t836, 0
  %t838 = extractvalue {i64, i1} %t836, 1
  br i1 %t838, label %fixslow183, label %fixmerge184
fixslow183:
  %t839 = call i64 @rt_add(i64 %t832, i64 8)
  br label %fixmerge184
fixmerge184:
  %t840 = phi i64 [ %t837, %fixfast182 ], [ %t839, %fixslow183 ]
  %t841 = load i64, ptr @"scheme.base:number->string"
  %t842 = call fastcc i64 @"min-entry:$scheme.base$ccode$cnumber->string"(i64 %t841, i64 1, i64 %t840, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t843 = call i64 @rt_string_append(i64 %t820, i64 %t842)
  %t844 = ptrtoint ptr @.str.obj.79 to i64
  %t845 = or i64 %t844, 7
  %t846 = call i64 @rt_string_append(i64 %t843, i64 %t845)
  ret i64 %t846
else178:
  %t847 = and i64 %self, -8
  %t848 = inttoptr i64 %t847 to ptr
  %t849 = getelementptr i64, ptr %t848, i64 3
  %t850 = load i64, ptr %t849
  %t851 = call i64 @rt_string_ref(i64 %t850, i64 %a0)
  %t852 = load i64, ptr @"scheme.base:char=?"
  %t853 = call fastcc i64 @"min-entry:$scheme.base$ccode$cchar=?"(i64 %t852, i64 2, i64 %t851, i64 2569, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t854 = icmp ne i64 %t853, 1
  br i1 %t854, label %then185, label %else186
then185:
  %t855 = or i64 %a0, 8
  %t856 = and i64 %t855, 7
  %t857 = icmp eq i64 %t856, 0
  br i1 %t857, label %fixfast187, label %fixslow188
fixfast187:
  %t858 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %a0, i64 8)
  %t859 = extractvalue {i64, i1} %t858, 0
  %t860 = extractvalue {i64, i1} %t858, 1
  br i1 %t860, label %fixslow188, label %fixmerge189
fixslow188:
  %t861 = call i64 @rt_add(i64 %a0, i64 8)
  br label %fixmerge189
fixmerge189:
  %t862 = phi i64 [ %t859, %fixfast187 ], [ %t861, %fixslow188 ]
  %t863 = or i64 %a1, 8
  %t864 = and i64 %t863, 7
  %t865 = icmp eq i64 %t864, 0
  br i1 %t865, label %fixfast190, label %fixslow191
fixfast190:
  %t866 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %a1, i64 8)
  %t867 = extractvalue {i64, i1} %t866, 0
  %t868 = extractvalue {i64, i1} %t866, 1
  br i1 %t868, label %fixslow191, label %fixmerge192
fixslow191:
  %t869 = call i64 @rt_add(i64 %a1, i64 8)
  br label %fixmerge192
fixmerge192:
  %t870 = phi i64 [ %t867, %fixfast190 ], [ %t869, %fixslow191 ]
  %t871 = or i64 %a0, 8
  %t872 = and i64 %t871, 7
  %t873 = icmp eq i64 %t872, 0
  br i1 %t873, label %fixfast193, label %fixslow194
fixfast193:
  %t874 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %a0, i64 8)
  %t875 = extractvalue {i64, i1} %t874, 0
  %t876 = extractvalue {i64, i1} %t874, 1
  br i1 %t876, label %fixslow194, label %fixmerge195
fixslow194:
  %t877 = call i64 @rt_add(i64 %a0, i64 8)
  br label %fixmerge195
fixmerge195:
  %t878 = phi i64 [ %t875, %fixfast193 ], [ %t877, %fixslow194 ]
  %t879 = musttail call fastcc i64 @"emit.base:code_253"(i64 %self, i64 3, i64 %t862, i64 %t870, i64 %t878, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t879
else186:
  %t880 = or i64 %a0, 8
  %t881 = and i64 %t880, 7
  %t882 = icmp eq i64 %t881, 0
  br i1 %t882, label %fixfast196, label %fixslow197
fixfast196:
  %t883 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %a0, i64 8)
  %t884 = extractvalue {i64, i1} %t883, 0
  %t885 = extractvalue {i64, i1} %t883, 1
  br i1 %t885, label %fixslow197, label %fixmerge198
fixslow197:
  %t886 = call i64 @rt_add(i64 %a0, i64 8)
  br label %fixmerge198
fixmerge198:
  %t887 = phi i64 [ %t884, %fixfast196 ], [ %t886, %fixslow197 ]
  %t888 = musttail call fastcc i64 @"emit.base:code_253"(i64 %self, i64 3, i64 %t887, i64 %a1, i64 %a2, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t888
}

define fastcc i64 @"emit.base:code:rd-report"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t889 = icmp eq i64 %argc, 4
  br i1 %t889, label %argok200, label %arityerr199
arityerr199:
  call void @rt_arity_error(i64 4, i64 %argc, ptr @.proc.81)
  unreachable
argok200:
  %t890 = call i64 @rt_car(i64 %a2)
  %t891 = call i64 @rt_cdr(i64 %a2)
  %t892 = load i64, ptr @"emit.internal:rd-fail-pos"
  %t893 = call fastcc i64 @"emit.internal:code:rd-fail-pos"(i64 %t892, i64 1, i64 %t891, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t894 = load i64, ptr @.sym.slot.83
  %t895 = icmp eq i64 %t894, 0
  br i1 %t895, label %intern201, label %interned202
intern201:
  %t896 = call i64 @rt_intern(ptr @.str.sym.82)
  store i64 %t896, ptr @.sym.slot.83
  br label %interned202
interned202:
  %t897 = phi i64 [ %t894, %argok200 ], [ %t896, %intern201 ]
  %t898 = call i64 @rt_eq_p(i64 %t890, i64 %t897)
  %t899 = icmp ne i64 %t898, 1
  br i1 %t899, label %then203, label %else204
then203:
  %t900 = ptrtoint ptr @.str.obj.85 to i64
  %t901 = or i64 %t900, 7
  %t902 = ptrtoint ptr @.str.obj.87 to i64
  %t903 = or i64 %t902, 7
  %t904 = call i64 @rt_cons(i64 %t901, i64 %t903)
  br label %merge205
else204:
  %t905 = load i64, ptr @.sym.slot.89
  %t906 = icmp eq i64 %t905, 0
  br i1 %t906, label %intern206, label %interned207
intern206:
  %t907 = call i64 @rt_intern(ptr @.str.sym.88)
  store i64 %t907, ptr @.sym.slot.89
  br label %interned207
interned207:
  %t908 = phi i64 [ %t905, %else204 ], [ %t907, %intern206 ]
  %t909 = call i64 @rt_eq_p(i64 %t890, i64 %t908)
  %t910 = icmp ne i64 %t909, 1
  br i1 %t910, label %then208, label %else209
then208:
  %t911 = ptrtoint ptr @.str.obj.91 to i64
  %t912 = or i64 %t911, 7
  %t913 = ptrtoint ptr @.str.obj.87 to i64
  %t914 = or i64 %t913, 7
  %t915 = call i64 @rt_cons(i64 %t912, i64 %t914)
  br label %merge210
else209:
  %t916 = load i64, ptr @.sym.slot.93
  %t917 = icmp eq i64 %t916, 0
  br i1 %t917, label %intern211, label %interned212
intern211:
  %t918 = call i64 @rt_intern(ptr @.str.sym.92)
  store i64 %t918, ptr @.sym.slot.93
  br label %interned212
interned212:
  %t919 = phi i64 [ %t916, %else209 ], [ %t918, %intern211 ]
  %t920 = call i64 @rt_eq_p(i64 %t890, i64 %t919)
  %t921 = icmp ne i64 %t920, 1
  br i1 %t921, label %then213, label %else214
then213:
  %t922 = ptrtoint ptr @.str.obj.95 to i64
  %t923 = or i64 %t922, 7
  %t924 = call i64 @rt_string_ref(i64 %a0, i64 %t893)
  %t925 = call i64 @rt_char_to_integer(i64 %t924)
  %t926 = or i64 %t925, 728
  %t927 = and i64 %t926, 7
  %t928 = icmp eq i64 %t927, 0
  br i1 %t928, label %fixfast216, label %fixslow217
fixfast216:
  %t929 = icmp eq i64 %t925, 728
  %t930 = select i1 %t929, i64 257, i64 1
  br label %fixmerge218
fixslow217:
  %t931 = call i64 @rt_num_eq(i64 %t925, i64 728)
  br label %fixmerge218
fixmerge218:
  %t932 = phi i64 [ %t930, %fixfast216 ], [ %t931, %fixslow217 ]
  %t933 = icmp ne i64 %t932, 1
  br i1 %t933, label %then219, label %else220
then219:
  %t934 = ptrtoint ptr @.str.obj.97 to i64
  %t935 = or i64 %t934, 7
  br label %merge221
else220:
  %t936 = or i64 %t925, 280
  %t937 = and i64 %t936, 7
  %t938 = icmp eq i64 %t937, 0
  br i1 %t938, label %fixfast222, label %fixslow223
fixfast222:
  %t939 = icmp eq i64 %t925, 280
  %t940 = select i1 %t939, i64 257, i64 1
  br label %fixmerge224
fixslow223:
  %t941 = call i64 @rt_num_eq(i64 %t925, i64 280)
  br label %fixmerge224
fixmerge224:
  %t942 = phi i64 [ %t940, %fixfast222 ], [ %t941, %fixslow223 ]
  %t943 = icmp ne i64 %t942, 1
  br i1 %t943, label %then225, label %else226
then225:
  %t944 = or i64 %t893, 8
  %t945 = and i64 %t944, 7
  %t946 = icmp eq i64 %t945, 0
  br i1 %t946, label %fixfast228, label %fixslow229
fixfast228:
  %t947 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %t893, i64 8)
  %t948 = extractvalue {i64, i1} %t947, 0
  %t949 = extractvalue {i64, i1} %t947, 1
  br i1 %t949, label %fixslow229, label %fixmerge230
fixslow229:
  %t950 = call i64 @rt_add(i64 %t893, i64 8)
  br label %fixmerge230
fixmerge230:
  %t951 = phi i64 [ %t948, %fixfast228 ], [ %t950, %fixslow229 ]
  %t952 = or i64 %t951, %a1
  %t953 = and i64 %t952, 7
  %t954 = icmp eq i64 %t953, 0
  br i1 %t954, label %fixfast231, label %fixslow232
fixfast231:
  %t955 = icmp slt i64 %t951, %a1
  %t956 = select i1 %t955, i64 257, i64 1
  br label %fixmerge233
fixslow232:
  %t957 = call i64 @rt_lt(i64 %t951, i64 %a1)
  br label %fixmerge233
fixmerge233:
  %t958 = phi i64 [ %t956, %fixfast231 ], [ %t957, %fixslow232 ]
  %t959 = icmp ne i64 %t958, 1
  br i1 %t959, label %then234, label %else235
then234:
  %t960 = or i64 %t893, 8
  %t961 = and i64 %t960, 7
  %t962 = icmp eq i64 %t961, 0
  br i1 %t962, label %fixfast237, label %fixslow238
fixfast237:
  %t963 = call {i64, i1} @llvm.sadd.with.overflow.i64(i64 %t893, i64 8)
  %t964 = extractvalue {i64, i1} %t963, 0
  %t965 = extractvalue {i64, i1} %t963, 1
  br i1 %t965, label %fixslow238, label %fixmerge239
fixslow238:
  %t966 = call i64 @rt_add(i64 %t893, i64 8)
  br label %fixmerge239
fixmerge239:
  %t967 = phi i64 [ %t964, %fixfast237 ], [ %t966, %fixslow238 ]
  %t968 = call i64 @rt_string_ref(i64 %a0, i64 %t967)
  %t969 = call i64 @rt_char_to_integer(i64 %t968)
  %t970 = or i64 %t969, 936
  %t971 = and i64 %t970, 7
  %t972 = icmp eq i64 %t971, 0
  br i1 %t972, label %fixfast240, label %fixslow241
fixfast240:
  %t973 = icmp eq i64 %t969, 936
  %t974 = select i1 %t973, i64 257, i64 1
  br label %fixmerge242
fixslow241:
  %t975 = call i64 @rt_num_eq(i64 %t969, i64 936)
  br label %fixmerge242
fixmerge242:
  %t976 = phi i64 [ %t974, %fixfast240 ], [ %t975, %fixslow241 ]
  br label %merge236
else235:
  br label %merge236
merge236:
  %t977 = phi i64 [ %t976, %fixmerge242 ], [ 1, %else235 ]
  br label %merge227
else226:
  br label %merge227
merge227:
  %t978 = phi i64 [ %t977, %merge236 ], [ 1, %else226 ]
  %t979 = icmp ne i64 %t978, 1
  br i1 %t979, label %then243, label %else244
then243:
  %t980 = ptrtoint ptr @.str.obj.99 to i64
  %t981 = or i64 %t980, 7
  br label %merge245
else244:
  %t982 = or i64 %t925, 280
  %t983 = and i64 %t982, 7
  %t984 = icmp eq i64 %t983, 0
  br i1 %t984, label %fixfast246, label %fixslow247
fixfast246:
  %t985 = icmp eq i64 %t925, 280
  %t986 = select i1 %t985, i64 257, i64 1
  br label %fixmerge248
fixslow247:
  %t987 = call i64 @rt_num_eq(i64 %t925, i64 280)
  br label %fixmerge248
fixmerge248:
  %t988 = phi i64 [ %t986, %fixfast246 ], [ %t987, %fixslow247 ]
  %t989 = icmp ne i64 %t988, 1
  br i1 %t989, label %then249, label %else250
then249:
  %t990 = ptrtoint ptr @.str.obj.101 to i64
  %t991 = or i64 %t990, 7
  br label %merge251
else250:
  %t992 = ptrtoint ptr @.str.obj.103 to i64
  %t993 = or i64 %t992, 7
  br label %merge251
merge251:
  %t994 = phi i64 [ %t991, %then249 ], [ %t993, %else250 ]
  br label %merge245
merge245:
  %t995 = phi i64 [ %t981, %then243 ], [ %t994, %merge251 ]
  br label %merge221
merge221:
  %t996 = phi i64 [ %t935, %then219 ], [ %t995, %merge245 ]
  %t997 = call i64 @rt_string_append(i64 %t923, i64 %t996)
  %t998 = ptrtoint ptr @.str.obj.87 to i64
  %t999 = or i64 %t998, 7
  %t1000 = call i64 @rt_cons(i64 %t997, i64 %t999)
  br label %merge215
else214:
  %t1001 = load i64, ptr @.sym.slot.105
  %t1002 = icmp eq i64 %t1001, 0
  br i1 %t1002, label %intern252, label %interned253
intern252:
  %t1003 = call i64 @rt_intern(ptr @.str.sym.104)
  store i64 %t1003, ptr @.sym.slot.105
  br label %interned253
interned253:
  %t1004 = phi i64 [ %t1001, %else214 ], [ %t1003, %intern252 ]
  %t1005 = call i64 @rt_eq_p(i64 %t890, i64 %t1004)
  %t1006 = icmp ne i64 %t1005, 1
  br i1 %t1006, label %then254, label %else255
then254:
  %t1007 = ptrtoint ptr @.str.obj.107 to i64
  %t1008 = or i64 %t1007, 7
  %t1009 = ptrtoint ptr @.str.obj.87 to i64
  %t1010 = or i64 %t1009, 7
  %t1011 = call i64 @rt_cons(i64 %t1008, i64 %t1010)
  br label %merge256
else255:
  %t1012 = load i64, ptr @.sym.slot.109
  %t1013 = icmp eq i64 %t1012, 0
  br i1 %t1013, label %intern257, label %interned258
intern257:
  %t1014 = call i64 @rt_intern(ptr @.str.sym.108)
  store i64 %t1014, ptr @.sym.slot.109
  br label %interned258
interned258:
  %t1015 = phi i64 [ %t1012, %else255 ], [ %t1014, %intern257 ]
  %t1016 = call i64 @rt_eq_p(i64 %t890, i64 %t1015)
  %t1017 = icmp ne i64 %t1016, 1
  br i1 %t1017, label %then259, label %else260
then259:
  %t1018 = ptrtoint ptr @.str.obj.111 to i64
  %t1019 = or i64 %t1018, 7
  %t1020 = call i64 @rt_cons(i64 %t1019, i64 1)
  br label %merge261
else260:
  %t1021 = load i64, ptr @.sym.slot.113
  %t1022 = icmp eq i64 %t1021, 0
  br i1 %t1022, label %intern262, label %interned263
intern262:
  %t1023 = call i64 @rt_intern(ptr @.str.sym.112)
  store i64 %t1023, ptr @.sym.slot.113
  br label %interned263
interned263:
  %t1024 = phi i64 [ %t1021, %else260 ], [ %t1023, %intern262 ]
  %t1025 = call i64 @rt_eq_p(i64 %t890, i64 %t1024)
  %t1026 = icmp ne i64 %t1025, 1
  br i1 %t1026, label %then264, label %else265
then264:
  %t1027 = ptrtoint ptr @.str.obj.115 to i64
  %t1028 = or i64 %t1027, 7
  %t1029 = call i64 @rt_cons(i64 %t1028, i64 1)
  br label %merge266
else265:
  %t1030 = load i64, ptr @.sym.slot.117
  %t1031 = icmp eq i64 %t1030, 0
  br i1 %t1031, label %intern267, label %interned268
intern267:
  %t1032 = call i64 @rt_intern(ptr @.str.sym.116)
  store i64 %t1032, ptr @.sym.slot.117
  br label %interned268
interned268:
  %t1033 = phi i64 [ %t1030, %else265 ], [ %t1032, %intern267 ]
  %t1034 = call i64 @rt_eq_p(i64 %t890, i64 %t1033)
  %t1035 = icmp ne i64 %t1034, 1
  br i1 %t1035, label %then269, label %else270
then269:
  %t1036 = ptrtoint ptr @.str.obj.119 to i64
  %t1037 = or i64 %t1036, 7
  %t1038 = call i64 @rt_cons(i64 %t1037, i64 1)
  br label %merge271
else270:
  %t1039 = load i64, ptr @.sym.slot.121
  %t1040 = icmp eq i64 %t1039, 0
  br i1 %t1040, label %intern272, label %interned273
intern272:
  %t1041 = call i64 @rt_intern(ptr @.str.sym.120)
  store i64 %t1041, ptr @.sym.slot.121
  br label %interned273
interned273:
  %t1042 = phi i64 [ %t1039, %else270 ], [ %t1041, %intern272 ]
  %t1043 = call i64 @rt_eq_p(i64 %t890, i64 %t1042)
  %t1044 = icmp ne i64 %t1043, 1
  br i1 %t1044, label %then274, label %else275
then274:
  %t1045 = ptrtoint ptr @.str.obj.123 to i64
  %t1046 = or i64 %t1045, 7
  %t1047 = call i64 @rt_cons(i64 %t1046, i64 1)
  br label %merge276
else275:
  %t1048 = load i64, ptr @.sym.slot.125
  %t1049 = icmp eq i64 %t1048, 0
  br i1 %t1049, label %intern277, label %interned278
intern277:
  %t1050 = call i64 @rt_intern(ptr @.str.sym.124)
  store i64 %t1050, ptr @.sym.slot.125
  br label %interned278
interned278:
  %t1051 = phi i64 [ %t1048, %else275 ], [ %t1050, %intern277 ]
  %t1052 = call i64 @rt_eq_p(i64 %t890, i64 %t1051)
  %t1053 = icmp ne i64 %t1052, 1
  br i1 %t1053, label %then279, label %else280
then279:
  %t1054 = ptrtoint ptr @.str.obj.127 to i64
  %t1055 = or i64 %t1054, 7
  %t1056 = call i64 @rt_cons(i64 %t1055, i64 1)
  br label %merge281
else280:
  %t1057 = load i64, ptr @.sym.slot.129
  %t1058 = icmp eq i64 %t1057, 0
  br i1 %t1058, label %intern282, label %interned283
intern282:
  %t1059 = call i64 @rt_intern(ptr @.str.sym.128)
  store i64 %t1059, ptr @.sym.slot.129
  br label %interned283
interned283:
  %t1060 = phi i64 [ %t1057, %else280 ], [ %t1059, %intern282 ]
  %t1061 = call i64 @rt_eq_p(i64 %t890, i64 %t1060)
  %t1062 = icmp ne i64 %t1061, 1
  br i1 %t1062, label %then284, label %else285
then284:
  %t1063 = ptrtoint ptr @.str.obj.131 to i64
  %t1064 = or i64 %t1063, 7
  %t1065 = call i64 @rt_cons(i64 %t1064, i64 1)
  br label %merge286
else285:
  %t1066 = load i64, ptr @.sym.slot.133
  %t1067 = icmp eq i64 %t1066, 0
  br i1 %t1067, label %intern287, label %interned288
intern287:
  %t1068 = call i64 @rt_intern(ptr @.str.sym.132)
  store i64 %t1068, ptr @.sym.slot.133
  br label %interned288
interned288:
  %t1069 = phi i64 [ %t1066, %else285 ], [ %t1068, %intern287 ]
  %t1070 = call i64 @rt_eq_p(i64 %t890, i64 %t1069)
  %t1071 = icmp ne i64 %t1070, 1
  br i1 %t1071, label %then289, label %else290
then289:
  %t1072 = ptrtoint ptr @.str.obj.135 to i64
  %t1073 = or i64 %t1072, 7
  %t1074 = ptrtoint ptr @.str.obj.137 to i64
  %t1075 = or i64 %t1074, 7
  %t1076 = call i64 @rt_cons(i64 %t1073, i64 %t1075)
  br label %merge291
else290:
  %t1077 = load i64, ptr @.sym.slot.139
  %t1078 = icmp eq i64 %t1077, 0
  br i1 %t1078, label %intern292, label %interned293
intern292:
  %t1079 = call i64 @rt_intern(ptr @.str.sym.138)
  store i64 %t1079, ptr @.sym.slot.139
  br label %interned293
interned293:
  %t1080 = phi i64 [ %t1077, %else290 ], [ %t1079, %intern292 ]
  %t1081 = call i64 @rt_eq_p(i64 %t890, i64 %t1080)
  %t1082 = icmp ne i64 %t1081, 1
  br i1 %t1082, label %then294, label %else295
then294:
  %t1083 = ptrtoint ptr @.str.obj.141 to i64
  %t1084 = or i64 %t1083, 7
  %t1085 = ptrtoint ptr @.str.obj.137 to i64
  %t1086 = or i64 %t1085, 7
  %t1087 = call i64 @rt_cons(i64 %t1084, i64 %t1086)
  br label %merge296
else295:
  %t1088 = load i64, ptr @.sym.slot.143
  %t1089 = icmp eq i64 %t1088, 0
  br i1 %t1089, label %intern297, label %interned298
intern297:
  %t1090 = call i64 @rt_intern(ptr @.str.sym.142)
  store i64 %t1090, ptr @.sym.slot.143
  br label %interned298
interned298:
  %t1091 = phi i64 [ %t1088, %else295 ], [ %t1090, %intern297 ]
  %t1092 = call i64 @rt_eq_p(i64 %t890, i64 %t1091)
  %t1093 = icmp ne i64 %t1092, 1
  br i1 %t1093, label %then299, label %else300
then299:
  %t1094 = ptrtoint ptr @.str.obj.145 to i64
  %t1095 = or i64 %t1094, 7
  %t1096 = ptrtoint ptr @.str.obj.147 to i64
  %t1097 = or i64 %t1096, 7
  %t1098 = call i64 @rt_string_append(i64 %t1095, i64 %t1097)
  %t1099 = call i64 @rt_cons(i64 %t1098, i64 1)
  br label %merge301
else300:
  %t1100 = ptrtoint ptr @.str.obj.149 to i64
  %t1101 = or i64 %t1100, 7
  %t1102 = call i64 @rt_cons(i64 %t1101, i64 1)
  br label %merge301
merge301:
  %t1103 = phi i64 [ %t1099, %then299 ], [ %t1102, %else300 ]
  br label %merge296
merge296:
  %t1104 = phi i64 [ %t1087, %then294 ], [ %t1103, %merge301 ]
  br label %merge291
merge291:
  %t1105 = phi i64 [ %t1076, %then289 ], [ %t1104, %merge296 ]
  br label %merge286
merge286:
  %t1106 = phi i64 [ %t1065, %then284 ], [ %t1105, %merge291 ]
  br label %merge281
merge281:
  %t1107 = phi i64 [ %t1056, %then279 ], [ %t1106, %merge286 ]
  br label %merge276
merge276:
  %t1108 = phi i64 [ %t1047, %then274 ], [ %t1107, %merge281 ]
  br label %merge271
merge271:
  %t1109 = phi i64 [ %t1038, %then269 ], [ %t1108, %merge276 ]
  br label %merge266
merge266:
  %t1110 = phi i64 [ %t1029, %then264 ], [ %t1109, %merge271 ]
  br label %merge261
merge261:
  %t1111 = phi i64 [ %t1020, %then259 ], [ %t1110, %merge266 ]
  br label %merge256
merge256:
  %t1112 = phi i64 [ %t1011, %then254 ], [ %t1111, %merge261 ]
  br label %merge215
merge215:
  %t1113 = phi i64 [ %t1000, %merge221 ], [ %t1112, %merge256 ]
  br label %merge210
merge210:
  %t1114 = phi i64 [ %t915, %then208 ], [ %t1113, %merge215 ]
  br label %merge205
merge205:
  %t1115 = phi i64 [ %t904, %then203 ], [ %t1114, %merge210 ]
  %t1116 = call i64 @rt_car(i64 %t1115)
  %t1117 = call i64 @rt_cdr(i64 %t1115)
  %t1118 = icmp ne i64 %a3, 1
  br i1 %t1118, label %then302, label %else303
then302:
  %t1119 = call ptr @rt_alloc_words(i64 5)
  %t1120 = ptrtoint ptr %t1119 to i64
  store i64 ptrtoint (ptr @"emit.base:code_253" to i64), ptr %t1119
  %t1121 = or i64 %t1120, 4
  %t1122 = getelementptr i64, ptr %t1119, i64 1
  store i64 %t893, ptr %t1122
  %t1123 = getelementptr i64, ptr %t1119, i64 2
  store i64 %a3, ptr %t1123
  %t1124 = getelementptr i64, ptr %t1119, i64 3
  store i64 %a0, ptr %t1124
  %t1125 = getelementptr i64, ptr %t1119, i64 4
  store i64 %t1121, ptr %t1125
  %t1126 = call fastcc i64 @"emit.base:code_253"(i64 %t1121, i64 3, i64 0, i64 8, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t1127 = icmp ne i64 %t1117, 1
  br i1 %t1127, label %then304, label %else305
then304:
  %t1128 = call i64 @rt_string_append(i64 %t1126, i64 %t1116)
  %t1129 = load i64, ptr @"emit.base:%read-error"
  call void @rt_check_callable(i64 %t1129)
  %t1130 = and i64 %t1129, -8
  %t1131 = inttoptr i64 %t1130 to ptr
  %t1132 = load i64, ptr %t1131
  %t1133 = inttoptr i64 %t1132 to ptr
  %t1134 = musttail call fastcc i64 %t1133(i64 %t1129, i64 1, i64 %t1128, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t1134
else305:
  %t1135 = call i64 @rt_string_append(i64 %t1126, i64 %t1116)
  %t1136 = load i64, ptr @"emit.internal:rd-token-at"
  %t1137 = call fastcc i64 @"emit.internal:code:rd-token-at"(i64 %t1136, i64 3, i64 %a0, i64 %a1, i64 %t893, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t1138 = load i64, ptr @"emit.base:%read-error"
  call void @rt_check_callable(i64 %t1138)
  %t1139 = and i64 %t1138, -8
  %t1140 = inttoptr i64 %t1139 to ptr
  %t1141 = load i64, ptr %t1140
  %t1142 = inttoptr i64 %t1141 to ptr
  %t1143 = musttail call fastcc i64 %t1142(i64 %t1138, i64 2, i64 %t1135, i64 %t1137, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t1143
else303:
  %t1144 = icmp ne i64 %t1117, 1
  br i1 %t1144, label %then306, label %else307
then306:
  %t1145 = load i64, ptr @.sym.slot.15
  %t1146 = icmp eq i64 %t1145, 0
  br i1 %t1146, label %intern308, label %interned309
intern308:
  %t1147 = call i64 @rt_intern(ptr @.str.sym.14)
  store i64 %t1147, ptr @.sym.slot.15
  br label %interned309
interned309:
  %t1148 = phi i64 [ %t1145, %then306 ], [ %t1147, %intern308 ]
  %t1149 = call i64 @rt_string_append(i64 %t1116, i64 %t1117)
  %t1150 = load i64, ptr @"emit.base:%read-error"
  call void @rt_check_callable(i64 %t1150)
  %t1151 = and i64 %t1150, -8
  %t1152 = inttoptr i64 %t1151 to ptr
  %t1153 = load i64, ptr %t1152
  %t1154 = inttoptr i64 %t1153 to ptr
  %t1155 = musttail call fastcc i64 %t1154(i64 %t1150, i64 3, i64 %t1148, i64 %t1149, i64 %t893, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t1155
else307:
  %t1156 = load i64, ptr @.sym.slot.15
  %t1157 = icmp eq i64 %t1156, 0
  br i1 %t1157, label %intern310, label %interned311
intern310:
  %t1158 = call i64 @rt_intern(ptr @.str.sym.14)
  store i64 %t1158, ptr @.sym.slot.15
  br label %interned311
interned311:
  %t1159 = phi i64 [ %t1156, %else307 ], [ %t1158, %intern310 ]
  %t1160 = load i64, ptr @"emit.internal:rd-token-at"
  %t1161 = call fastcc i64 @"emit.internal:code:rd-token-at"(i64 %t1160, i64 3, i64 %a0, i64 %a1, i64 %t893, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t1162 = load i64, ptr @"emit.base:%read-error"
  call void @rt_check_callable(i64 %t1162)
  %t1163 = and i64 %t1162, -8
  %t1164 = inttoptr i64 %t1163 to ptr
  %t1165 = load i64, ptr %t1164
  %t1166 = inttoptr i64 %t1165 to ptr
  %t1167 = musttail call fastcc i64 %t1166(i64 %t1162, i64 3, i64 %t1159, i64 %t1116, i64 %t1161, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t1167
}

define fastcc i64 @"emit.base:code:read-from-string"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t1171 = icmp eq i64 %argc, 1
  br i1 %t1171, label %argok313, label %arityerr312
arityerr312:
  call void @rt_arity_error(i64 1, i64 %argc, ptr @.proc.151)
  unreachable
argok313:
  %t1172 = load i64, ptr @"emit.internal:rd-set-more!"
  %t1173 = call fastcc i64 @"emit.internal:code:rd-set-more!"(i64 %t1172, i64 1, i64 1, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t1174 = call i64 @rt_string_length(i64 %a0)
  %t1175 = load i64, ptr @"emit.internal:rd-state"
  %t1176 = call fastcc i64 @"emit.internal:code:rd-state"(i64 %t1175, i64 1, i64 1, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t1177 = load i64, ptr @"emit.internal:rd-skip-ws"
  %t1178 = call fastcc i64 @"emit.internal:code:rd-skip-ws"(i64 %t1177, i64 4, i64 %a0, i64 %t1174, i64 0, i64 %t1176, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t1179 = load i64, ptr @"emit.internal:rd-datum"
  %t1180 = call fastcc i64 @"emit.internal:code:rd-datum"(i64 %t1179, i64 4, i64 %a0, i64 %t1174, i64 %t1178, i64 %t1176, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t1181 = load i64, ptr @"emit.internal:rd-finish"
  %t1182 = call fastcc i64 @"emit.internal:code:rd-finish"(i64 %t1181, i64 2, i64 %t1176, i64 %t1180, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t1183 = call i64 @rt_cdr(i64 %t1182)
  %t1184 = load i64, ptr @"emit.internal:rd-fail?"
  %t1185 = call fastcc i64 @"emit.internal:code:rd-fail?"(i64 %t1184, i64 1, i64 %t1183, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t1186 = icmp ne i64 %t1185, 1
  br i1 %t1186, label %then314, label %else315
then314:
  %t1187 = load i64, ptr @"emit.base:rd-report"
  call void @rt_check_callable(i64 %t1187)
  %t1188 = and i64 %t1187, -8
  %t1189 = inttoptr i64 %t1188 to ptr
  %t1190 = load i64, ptr %t1189
  %t1191 = inttoptr i64 %t1190 to ptr
  %t1192 = musttail call fastcc i64 %t1191(i64 %t1187, i64 4, i64 %a0, i64 %t1174, i64 %t1182, i64 1, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t1192
else315:
  %t1193 = call i64 @rt_car(i64 %t1182)
  ret i64 %t1193
}

define fastcc i64 @"emit.base:code:read-all-from-string"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t1197 = icmp eq i64 %argc, 1
  br i1 %t1197, label %argok317, label %arityerr316
arityerr316:
  call void @rt_arity_error(i64 1, i64 %argc, ptr @.proc.153)
  unreachable
argok317:
  %t1198 = load i64, ptr @"emit.base:rd-all"
  call void @rt_check_callable(i64 %t1198)
  %t1199 = and i64 %t1198, -8
  %t1200 = inttoptr i64 %t1199 to ptr
  %t1201 = load i64, ptr %t1200
  %t1202 = inttoptr i64 %t1201 to ptr
  %t1203 = musttail call fastcc i64 %t1202(i64 %t1198, i64 3, i64 %a0, i64 1, i64 1, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t1203
}

define fastcc i64 @"emit.base:code:read-all-from-string-ci"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t1207 = icmp eq i64 %argc, 1
  br i1 %t1207, label %argok319, label %arityerr318
arityerr318:
  call void @rt_arity_error(i64 1, i64 %argc, ptr @.proc.155)
  unreachable
argok319:
  %t1208 = load i64, ptr @"emit.base:rd-all"
  call void @rt_check_callable(i64 %t1208)
  %t1209 = and i64 %t1208, -8
  %t1210 = inttoptr i64 %t1209 to ptr
  %t1211 = load i64, ptr %t1210
  %t1212 = inttoptr i64 %t1211 to ptr
  %t1213 = musttail call fastcc i64 %t1212(i64 %t1208, i64 3, i64 %a0, i64 257, i64 1, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t1213
}

define fastcc i64 @"emit.base:code:read-all-from-source"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t1217 = icmp eq i64 %argc, 2
  br i1 %t1217, label %argok321, label %arityerr320
arityerr320:
  call void @rt_arity_error(i64 2, i64 %argc, ptr @.proc.157)
  unreachable
argok321:
  %t1218 = load i64, ptr @"emit.base:rd-all"
  call void @rt_check_callable(i64 %t1218)
  %t1219 = and i64 %t1218, -8
  %t1220 = inttoptr i64 %t1219 to ptr
  %t1221 = load i64, ptr %t1220
  %t1222 = inttoptr i64 %t1221 to ptr
  %t1223 = musttail call fastcc i64 %t1222(i64 %t1218, i64 3, i64 %a0, i64 1, i64 %a1, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t1223
}

define fastcc i64 @"emit.base:code:read-all-from-source-ci"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t1227 = icmp eq i64 %argc, 2
  br i1 %t1227, label %argok323, label %arityerr322
arityerr322:
  call void @rt_arity_error(i64 2, i64 %argc, ptr @.proc.159)
  unreachable
argok323:
  %t1228 = load i64, ptr @"emit.base:rd-all"
  call void @rt_check_callable(i64 %t1228)
  %t1229 = and i64 %t1228, -8
  %t1230 = inttoptr i64 %t1229 to ptr
  %t1231 = load i64, ptr %t1230
  %t1232 = inttoptr i64 %t1231 to ptr
  %t1233 = musttail call fastcc i64 %t1232(i64 %t1228, i64 3, i64 %a0, i64 257, i64 %a1, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t1233
}

define fastcc i64 @"emit.base:code_283"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t1237 = icmp eq i64 %argc, 2
  br i1 %t1237, label %argok325, label %arityerr324
arityerr324:
  call void @rt_arity_error(i64 2, i64 %argc, ptr @.proc.161)
  unreachable
argok325:
  %t1238 = load i64, ptr @"emit.internal:rd-fail?"
  %t1239 = call fastcc i64 @"emit.internal:code:rd-fail?"(i64 %t1238, i64 1, i64 %a0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t1240 = icmp ne i64 %t1239, 1
  br i1 %t1240, label %then326, label %else327
then326:
  %t1241 = and i64 %self, -8
  %t1242 = inttoptr i64 %t1241 to ptr
  %t1243 = getelementptr i64, ptr %t1242, i64 1
  %t1244 = load i64, ptr %t1243
  %t1245 = and i64 %self, -8
  %t1246 = inttoptr i64 %t1245 to ptr
  %t1247 = getelementptr i64, ptr %t1246, i64 2
  %t1248 = load i64, ptr %t1247
  %t1249 = load i64, ptr @.sym.slot.83
  %t1250 = icmp eq i64 %t1249, 0
  br i1 %t1250, label %intern328, label %interned329
intern328:
  %t1251 = call i64 @rt_intern(ptr @.str.sym.82)
  store i64 %t1251, ptr @.sym.slot.83
  br label %interned329
interned329:
  %t1252 = phi i64 [ %t1249, %then326 ], [ %t1251, %intern328 ]
  %t1253 = call i64 @rt_cons(i64 %t1252, i64 %a0)
  %t1254 = and i64 %self, -8
  %t1255 = inttoptr i64 %t1254 to ptr
  %t1256 = getelementptr i64, ptr %t1255, i64 3
  %t1257 = load i64, ptr %t1256
  %t1258 = load i64, ptr @"emit.base:rd-report"
  call void @rt_check_callable(i64 %t1258)
  %t1259 = and i64 %t1258, -8
  %t1260 = inttoptr i64 %t1259 to ptr
  %t1261 = load i64, ptr %t1260
  %t1262 = inttoptr i64 %t1261 to ptr
  %t1263 = musttail call fastcc i64 %t1262(i64 %t1258, i64 4, i64 %t1244, i64 %t1248, i64 %t1253, i64 %t1257, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t1263
else327:
  %t1264 = and i64 %self, -8
  %t1265 = inttoptr i64 %t1264 to ptr
  %t1266 = getelementptr i64, ptr %t1265, i64 2
  %t1267 = load i64, ptr %t1266
  %t1268 = or i64 %a0, %t1267
  %t1269 = and i64 %t1268, 7
  %t1270 = icmp eq i64 %t1269, 0
  br i1 %t1270, label %fixfast330, label %fixslow331
fixfast330:
  %t1271 = icmp slt i64 %a0, %t1267
  %t1272 = select i1 %t1271, i64 257, i64 1
  br label %fixmerge332
fixslow331:
  %t1273 = call i64 @rt_lt(i64 %a0, i64 %t1267)
  br label %fixmerge332
fixmerge332:
  %t1274 = phi i64 [ %t1272, %fixfast330 ], [ %t1273, %fixslow331 ]
  %t1275 = icmp ne i64 %t1274, 1
  br i1 %t1275, label %then333, label %else334
then333:
  %t1276 = and i64 %self, -8
  %t1277 = inttoptr i64 %t1276 to ptr
  %t1278 = getelementptr i64, ptr %t1277, i64 4
  %t1279 = load i64, ptr %t1278
  %t1280 = load i64, ptr @"emit.internal:rd-state-child"
  %t1281 = call fastcc i64 @"emit.internal:code:rd-state-child"(i64 %t1280, i64 1, i64 %t1279, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t1282 = and i64 %self, -8
  %t1283 = inttoptr i64 %t1282 to ptr
  %t1284 = getelementptr i64, ptr %t1283, i64 1
  %t1285 = load i64, ptr %t1284
  %t1286 = and i64 %self, -8
  %t1287 = inttoptr i64 %t1286 to ptr
  %t1288 = getelementptr i64, ptr %t1287, i64 2
  %t1289 = load i64, ptr %t1288
  %t1290 = load i64, ptr @"emit.internal:rd-datum"
  %t1291 = call fastcc i64 @"emit.internal:code:rd-datum"(i64 %t1290, i64 4, i64 %t1285, i64 %t1289, i64 %a0, i64 %t1281, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t1292 = load i64, ptr @"emit.internal:rd-finish"
  %t1293 = call fastcc i64 @"emit.internal:code:rd-finish"(i64 %t1292, i64 2, i64 %t1281, i64 %t1291, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t1294 = call i64 @rt_cdr(i64 %t1293)
  %t1295 = load i64, ptr @"emit.internal:rd-fail?"
  %t1296 = call fastcc i64 @"emit.internal:code:rd-fail?"(i64 %t1295, i64 1, i64 %t1294, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t1297 = icmp ne i64 %t1296, 1
  br i1 %t1297, label %then335, label %else336
then335:
  %t1298 = and i64 %self, -8
  %t1299 = inttoptr i64 %t1298 to ptr
  %t1300 = getelementptr i64, ptr %t1299, i64 1
  %t1301 = load i64, ptr %t1300
  %t1302 = and i64 %self, -8
  %t1303 = inttoptr i64 %t1302 to ptr
  %t1304 = getelementptr i64, ptr %t1303, i64 2
  %t1305 = load i64, ptr %t1304
  %t1306 = and i64 %self, -8
  %t1307 = inttoptr i64 %t1306 to ptr
  %t1308 = getelementptr i64, ptr %t1307, i64 3
  %t1309 = load i64, ptr %t1308
  %t1310 = load i64, ptr @"emit.base:rd-report"
  call void @rt_check_callable(i64 %t1310)
  %t1311 = and i64 %t1310, -8
  %t1312 = inttoptr i64 %t1311 to ptr
  %t1313 = load i64, ptr %t1312
  %t1314 = inttoptr i64 %t1313 to ptr
  %t1315 = musttail call fastcc i64 %t1314(i64 %t1310, i64 4, i64 %t1301, i64 %t1305, i64 %t1293, i64 %t1309, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t1315
else336:
  %t1316 = and i64 %self, -8
  %t1317 = inttoptr i64 %t1316 to ptr
  %t1318 = getelementptr i64, ptr %t1317, i64 1
  %t1319 = load i64, ptr %t1318
  %t1320 = and i64 %self, -8
  %t1321 = inttoptr i64 %t1320 to ptr
  %t1322 = getelementptr i64, ptr %t1321, i64 2
  %t1323 = load i64, ptr %t1322
  %t1324 = call i64 @rt_cdr(i64 %t1293)
  %t1325 = and i64 %self, -8
  %t1326 = inttoptr i64 %t1325 to ptr
  %t1327 = getelementptr i64, ptr %t1326, i64 4
  %t1328 = load i64, ptr %t1327
  %t1329 = load i64, ptr @"emit.internal:rd-skip-ws"
  %t1330 = call fastcc i64 @"emit.internal:code:rd-skip-ws"(i64 %t1329, i64 4, i64 %t1319, i64 %t1323, i64 %t1324, i64 %t1328, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t1331 = call i64 @rt_car(i64 %t1293)
  %t1332 = call i64 @rt_cons(i64 %t1331, i64 %a1)
  %t1333 = musttail call fastcc i64 @"emit.base:code_283"(i64 %self, i64 2, i64 %t1330, i64 %t1332, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t1333
else334:
  %t1334 = load i64, ptr @"scheme.base:reverse"
  %t1335 = musttail call fastcc i64 @"scheme.base:code:reverse"(i64 %t1334, i64 1, i64 %a1, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t1335
}

define fastcc i64 @"emit.base:code:rd-all"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t1336 = icmp eq i64 %argc, 3
  br i1 %t1336, label %argok338, label %arityerr337
arityerr337:
  call void @rt_arity_error(i64 3, i64 %argc, ptr @.proc.163)
  unreachable
argok338:
  %t1337 = load i64, ptr @"emit.internal:rd-set-more!"
  %t1338 = call fastcc i64 @"emit.internal:code:rd-set-more!"(i64 %t1337, i64 1, i64 1, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t1339 = call i64 @rt_string_length(i64 %a0)
  %t1340 = load i64, ptr @"emit.internal:rd-state"
  %t1341 = call fastcc i64 @"emit.internal:code:rd-state"(i64 %t1340, i64 1, i64 %a1, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t1342 = call ptr @rt_alloc_words(i64 6)
  %t1343 = ptrtoint ptr %t1342 to i64
  store i64 ptrtoint (ptr @"emit.base:code_283" to i64), ptr %t1342
  %t1344 = or i64 %t1343, 4
  %t1345 = getelementptr i64, ptr %t1342, i64 1
  store i64 %a0, ptr %t1345
  %t1346 = getelementptr i64, ptr %t1342, i64 2
  store i64 %t1339, ptr %t1346
  %t1347 = getelementptr i64, ptr %t1342, i64 3
  store i64 %a2, ptr %t1347
  %t1348 = getelementptr i64, ptr %t1342, i64 4
  store i64 %t1341, ptr %t1348
  %t1349 = getelementptr i64, ptr %t1342, i64 5
  store i64 %t1344, ptr %t1349
  %t1350 = load i64, ptr @"emit.internal:rd-skip-ws"
  %t1351 = call fastcc i64 @"emit.internal:code:rd-skip-ws"(i64 %t1350, i64 4, i64 %a0, i64 %t1339, i64 0, i64 %t1341, i64 0, i64 0, i64 0, i64 0, ptr null)
  %t1352 = musttail call fastcc i64 @"emit.base:code_283"(i64 %t1344, i64 2, i64 %t1351, i64 2, i64 0, i64 0, i64 0, i64 0, i64 0, i64 0, ptr null)
  ret i64 %t1352
}

define fastcc i64 @"emit.base:code:port-closed?"(i64 %self, i64 %argc, i64 %a0, i64 %a1, i64 %a2, i64 %a3, i64 %a4, i64 %a5, i64 %a6, i64 %a7, ptr %overflow) {
entry:
  %t1356 = icmp eq i64 %argc, 1
  br i1 %t1356, label %argok340, label %arityerr339
arityerr339:
  call void @rt_arity_error(i64 1, i64 %argc, ptr @.proc.165)
  unreachable
argok340:
  %t1357 = call i64 @rt_record_ref(i64 %a0, i64 40)
  ret i64 %t1357
}

define i64 @"emit.base:__init_1"() {
entry:
  %t17 = ptrtoint ptr @"clo.emit.base:code:fold-left" to i64
  %t18 = or i64 %t17, 4
  %t19 = call i64 @rt_root_slot(ptr @"emit.base:fold-left", i64 %t18)
  store i64 %t19, ptr @"emit.base:fold-left"
  ret i64 17
}

define i64 @"emit.base:__init_2"() {
entry:
  %t37 = ptrtoint ptr @"clo.emit.base:code:andmap" to i64
  %t38 = or i64 %t37, 4
  %t39 = call i64 @rt_root_slot(ptr @"emit.base:andmap", i64 %t38)
  store i64 %t39, ptr @"emit.base:andmap"
  ret i64 17
}

define i64 @"emit.base:__init_3"() {
entry:
  %t57 = ptrtoint ptr @"clo.emit.base:code:memp" to i64
  %t58 = or i64 %t57, 4
  %t59 = call i64 @rt_root_slot(ptr @"emit.base:memp", i64 %t58)
  store i64 %t59, ptr @"emit.base:memp"
  ret i64 17
}

define i64 @"emit.base:__init_4"() {
entry:
  %t81 = ptrtoint ptr @"clo.emit.base:code:list-head" to i64
  %t82 = or i64 %t81, 4
  %t83 = call i64 @rt_root_slot(ptr @"emit.base:list-head", i64 %t82)
  store i64 %t83, ptr @"emit.base:list-head"
  ret i64 17
}

define i64 @"emit.base:__init_5"() {
entry:
  %t100 = ptrtoint ptr @"clo.emit.base:code:%raise-kinded" to i64
  %t101 = or i64 %t100, 4
  %t102 = call i64 @rt_root_slot(ptr @"emit.base:%raise-kinded", i64 %t101)
  store i64 %t102, ptr @"emit.base:%raise-kinded"
  ret i64 17
}

define i64 @"emit.base:__init_6"() {
entry:
  %t133 = ptrtoint ptr @"clo.emit.base:code:%read-error" to i64
  %t134 = or i64 %t133, 4
  %t135 = call i64 @rt_root_slot(ptr @"emit.base:%read-error", i64 %t134)
  store i64 %t135, ptr @"emit.base:%read-error"
  ret i64 17
}

define i64 @"emit.base:__init_7"() {
entry:
  %t197 = ptrtoint ptr @"clo.emit.base:code:with-parameters" to i64
  %t198 = or i64 %t197, 4
  %t199 = call i64 @rt_root_slot(ptr @"emit.base:with-parameters", i64 %t198)
  store i64 %t199, ptr @"emit.base:with-parameters"
  ret i64 17
}

define i64 @"emit.base:__init_8"() {
entry:
  %t200 = call i64 @rt_root_slot(ptr @"emit.base:%ht-initial-buckets", i64 64)
  store i64 %t200, ptr @"emit.base:%ht-initial-buckets"
  ret i64 17
}

define i64 @"emit.base:__init_9"() {
entry:
  %t201 = call i64 @rt_root_slot(ptr @"emit.base:%ht-load-factor", i64 24)
  store i64 %t201, ptr @"emit.base:%ht-load-factor"
  ret i64 17
}

define i64 @"emit.base:__init_10"() {
entry:
  %t208 = ptrtoint ptr @"clo.emit.base:code:make-hash-table" to i64
  %t209 = or i64 %t208, 4
  %t210 = call i64 @rt_root_slot(ptr @"emit.base:make-hash-table", i64 %t209)
  store i64 %t210, ptr @"emit.base:make-hash-table"
  ret i64 17
}

define i64 @"emit.base:__init_11"() {
entry:
  %t217 = ptrtoint ptr @"clo.emit.base:code:make-eq-hash-table" to i64
  %t218 = or i64 %t217, 4
  %t219 = call i64 @rt_root_slot(ptr @"emit.base:make-eq-hash-table", i64 %t218)
  store i64 %t219, ptr @"emit.base:make-eq-hash-table"
  ret i64 17
}

define i64 @"emit.base:__init_12"() {
entry:
  %t222 = ptrtoint ptr @"clo.emit.base:code:hash-table?" to i64
  %t223 = or i64 %t222, 4
  %t224 = call i64 @rt_root_slot(ptr @"emit.base:hash-table?", i64 %t223)
  store i64 %t224, ptr @"emit.base:hash-table?"
  ret i64 17
}

define i64 @"emit.base:__init_13"() {
entry:
  %t228 = ptrtoint ptr @"clo.emit.base:code:%ht-count" to i64
  %t229 = or i64 %t228, 4
  %t230 = call i64 @rt_root_slot(ptr @"emit.base:%ht-count", i64 %t229)
  store i64 %t230, ptr @"emit.base:%ht-count"
  ret i64 17
}

define i64 @"emit.base:__init_14"() {
entry:
  %t234 = ptrtoint ptr @"clo.emit.base:code:%ht-buckets" to i64
  %t235 = or i64 %t234, 4
  %t236 = call i64 @rt_root_slot(ptr @"emit.base:%ht-buckets", i64 %t235)
  store i64 %t236, ptr @"emit.base:%ht-buckets"
  ret i64 17
}

define i64 @"emit.base:__init_15"() {
entry:
  %t240 = ptrtoint ptr @"clo.emit.base:code:%ht-identity?" to i64
  %t241 = or i64 %t240, 4
  %t242 = call i64 @rt_root_slot(ptr @"emit.base:%ht-identity?", i64 %t241)
  store i64 %t242, ptr @"emit.base:%ht-identity?"
  ret i64 17
}

define i64 @"emit.base:__init_16"() {
entry:
  %t246 = ptrtoint ptr @"clo.emit.base:code:%ht-set-count!" to i64
  %t247 = or i64 %t246, 4
  %t248 = call i64 @rt_root_slot(ptr @"emit.base:%ht-set-count!", i64 %t247)
  store i64 %t248, ptr @"emit.base:%ht-set-count!"
  ret i64 17
}

define i64 @"emit.base:__init_17"() {
entry:
  %t252 = ptrtoint ptr @"clo.emit.base:code:%ht-set-buckets!" to i64
  %t253 = or i64 %t252, 4
  %t254 = call i64 @rt_root_slot(ptr @"emit.base:%ht-set-buckets!", i64 %t253)
  store i64 %t254, ptr @"emit.base:%ht-set-buckets!"
  ret i64 17
}

define i64 @"emit.base:__init_18"() {
entry:
  %t265 = ptrtoint ptr @"clo.emit.base:code:%ht-hash" to i64
  %t266 = or i64 %t265, 4
  %t267 = call i64 @rt_root_slot(ptr @"emit.base:%ht-hash", i64 %t266)
  store i64 %t267, ptr @"emit.base:%ht-hash"
  ret i64 17
}

define i64 @"emit.base:__init_19"() {
entry:
  %t278 = ptrtoint ptr @"clo.emit.base:code:%ht-key=?" to i64
  %t279 = or i64 %t278, 4
  %t280 = call i64 @rt_root_slot(ptr @"emit.base:%ht-key=?", i64 %t279)
  store i64 %t280, ptr @"emit.base:%ht-key=?"
  ret i64 17
}

define i64 @"emit.base:__init_20"() {
entry:
  %t289 = ptrtoint ptr @"clo.emit.base:code:%ht-index" to i64
  %t290 = or i64 %t289, 4
  %t291 = call i64 @rt_root_slot(ptr @"emit.base:%ht-index", i64 %t290)
  store i64 %t291, ptr @"emit.base:%ht-index"
  ret i64 17
}

define i64 @"emit.base:__init_21"() {
entry:
  %t312 = ptrtoint ptr @"clo.emit.base:code:%ht-assoc" to i64
  %t313 = or i64 %t312, 4
  %t314 = call i64 @rt_root_slot(ptr @"emit.base:%ht-assoc", i64 %t313)
  store i64 %t314, ptr @"emit.base:%ht-assoc"
  ret i64 17
}

define i64 @"emit.base:__init_22"() {
entry:
  %t337 = ptrtoint ptr @"clo.emit.base:code:%ht-remove" to i64
  %t338 = or i64 %t337, 4
  %t339 = call i64 @rt_root_slot(ptr @"emit.base:%ht-remove", i64 %t338)
  store i64 %t339, ptr @"emit.base:%ht-remove"
  ret i64 17
}

define i64 @"emit.base:__init_23"() {
entry:
  %t363 = ptrtoint ptr @"clo.emit.base:code:hash-table-ref/default" to i64
  %t364 = or i64 %t363, 4
  %t365 = call i64 @rt_root_slot(ptr @"emit.base:hash-table-ref/default", i64 %t364)
  store i64 %t365, ptr @"emit.base:hash-table-ref/default"
  ret i64 17
}

define i64 @"emit.base:__init_24"() {
entry:
  %t388 = ptrtoint ptr @"clo.emit.base:code:hash-table-contains?" to i64
  %t389 = or i64 %t388, 4
  %t390 = call i64 @rt_root_slot(ptr @"emit.base:hash-table-contains?", i64 %t389)
  store i64 %t390, ptr @"emit.base:hash-table-contains?"
  ret i64 17
}

define i64 @"emit.base:__init_25"() {
entry:
  %t418 = ptrtoint ptr @"clo.emit.base:code:hash-table-ref" to i64
  %t419 = or i64 %t418, 4
  %t420 = call i64 @rt_root_slot(ptr @"emit.base:hash-table-ref", i64 %t419)
  store i64 %t420, ptr @"emit.base:hash-table-ref"
  ret i64 17
}

define i64 @"emit.base:__init_26"() {
entry:
  %t504 = ptrtoint ptr @"clo.emit.base:code:hash-table-set!" to i64
  %t505 = or i64 %t504, 4
  %t506 = call i64 @rt_root_slot(ptr @"emit.base:hash-table-set!", i64 %t505)
  store i64 %t506, ptr @"emit.base:hash-table-set!"
  ret i64 17
}

define i64 @"emit.base:__init_27"() {
entry:
  %t556 = ptrtoint ptr @"clo.emit.base:code:hash-table-delete!" to i64
  %t557 = or i64 %t556, 4
  %t558 = call i64 @rt_root_slot(ptr @"emit.base:hash-table-delete!", i64 %t557)
  store i64 %t558, ptr @"emit.base:hash-table-delete!"
  ret i64 17
}

define i64 @"emit.base:__init_28"() {
entry:
  %t672 = ptrtoint ptr @"clo.emit.base:code:%ht-grow!" to i64
  %t673 = or i64 %t672, 4
  %t674 = call i64 @rt_root_slot(ptr @"emit.base:%ht-grow!", i64 %t673)
  store i64 %t674, ptr @"emit.base:%ht-grow!"
  ret i64 17
}

define i64 @"emit.base:__init_29"() {
entry:
  %t682 = ptrtoint ptr @"clo.emit.base:code:hash-table-size" to i64
  %t683 = or i64 %t682, 4
  %t684 = call i64 @rt_root_slot(ptr @"emit.base:hash-table-size", i64 %t683)
  store i64 %t684, ptr @"emit.base:hash-table-size"
  ret i64 17
}

define i64 @"emit.base:__init_30"() {
entry:
  %t701 = ptrtoint ptr @"clo.emit.base:code:%ht-fold-buckets" to i64
  %t702 = or i64 %t701, 4
  %t703 = call i64 @rt_root_slot(ptr @"emit.base:%ht-fold-buckets", i64 %t702)
  store i64 %t703, ptr @"emit.base:%ht-fold-buckets"
  ret i64 17
}

define i64 @"emit.base:__init_31"() {
entry:
  %t751 = ptrtoint ptr @"clo.emit.base:code:hash-table->alist" to i64
  %t752 = or i64 %t751, 4
  %t753 = call i64 @rt_root_slot(ptr @"emit.base:hash-table->alist", i64 %t752)
  store i64 %t753, ptr @"emit.base:hash-table->alist"
  ret i64 17
}

define i64 @"emit.base:__init_32"() {
entry:
  %t767 = ptrtoint ptr @"clo.emit.base:code:hash-table-keys" to i64
  %t768 = or i64 %t767, 4
  %t769 = call i64 @rt_root_slot(ptr @"emit.base:hash-table-keys", i64 %t768)
  store i64 %t769, ptr @"emit.base:hash-table-keys"
  ret i64 17
}

define i64 @"emit.base:__init_33"() {
entry:
  %t783 = ptrtoint ptr @"clo.emit.base:code:hash-table-values" to i64
  %t784 = or i64 %t783, 4
  %t785 = call i64 @rt_root_slot(ptr @"emit.base:hash-table-values", i64 %t784)
  store i64 %t785, ptr @"emit.base:hash-table-values"
  ret i64 17
}

define i64 @"emit.base:__init_34"() {
entry:
  %t1168 = ptrtoint ptr @"clo.emit.base:code:rd-report" to i64
  %t1169 = or i64 %t1168, 4
  %t1170 = call i64 @rt_root_slot(ptr @"emit.base:rd-report", i64 %t1169)
  store i64 %t1170, ptr @"emit.base:rd-report"
  ret i64 17
}

define i64 @"emit.base:__init_35"() {
entry:
  %t1194 = ptrtoint ptr @"clo.emit.base:code:read-from-string" to i64
  %t1195 = or i64 %t1194, 4
  %t1196 = call i64 @rt_root_slot(ptr @"emit.base:read-from-string", i64 %t1195)
  store i64 %t1196, ptr @"emit.base:read-from-string"
  ret i64 17
}

define i64 @"emit.base:__init_36"() {
entry:
  %t1204 = ptrtoint ptr @"clo.emit.base:code:read-all-from-string" to i64
  %t1205 = or i64 %t1204, 4
  %t1206 = call i64 @rt_root_slot(ptr @"emit.base:read-all-from-string", i64 %t1205)
  store i64 %t1206, ptr @"emit.base:read-all-from-string"
  ret i64 17
}

define i64 @"emit.base:__init_37"() {
entry:
  %t1214 = ptrtoint ptr @"clo.emit.base:code:read-all-from-string-ci" to i64
  %t1215 = or i64 %t1214, 4
  %t1216 = call i64 @rt_root_slot(ptr @"emit.base:read-all-from-string-ci", i64 %t1215)
  store i64 %t1216, ptr @"emit.base:read-all-from-string-ci"
  ret i64 17
}

define i64 @"emit.base:__init_38"() {
entry:
  %t1224 = ptrtoint ptr @"clo.emit.base:code:read-all-from-source" to i64
  %t1225 = or i64 %t1224, 4
  %t1226 = call i64 @rt_root_slot(ptr @"emit.base:read-all-from-source", i64 %t1225)
  store i64 %t1226, ptr @"emit.base:read-all-from-source"
  ret i64 17
}

define i64 @"emit.base:__init_39"() {
entry:
  %t1234 = ptrtoint ptr @"clo.emit.base:code:read-all-from-source-ci" to i64
  %t1235 = or i64 %t1234, 4
  %t1236 = call i64 @rt_root_slot(ptr @"emit.base:read-all-from-source-ci", i64 %t1235)
  store i64 %t1236, ptr @"emit.base:read-all-from-source-ci"
  ret i64 17
}

define i64 @"emit.base:__init_40"() {
entry:
  %t1353 = ptrtoint ptr @"clo.emit.base:code:rd-all" to i64
  %t1354 = or i64 %t1353, 4
  %t1355 = call i64 @rt_root_slot(ptr @"emit.base:rd-all", i64 %t1354)
  store i64 %t1355, ptr @"emit.base:rd-all"
  ret i64 17
}

define i64 @"emit.base:__init_41"() {
entry:
  %t1358 = ptrtoint ptr @"clo.emit.base:code:port-closed?" to i64
  %t1359 = or i64 %t1358, 4
  %t1360 = call i64 @rt_root_slot(ptr @"emit.base:port-closed?", i64 %t1359)
  store i64 %t1360, ptr @"emit.base:port-closed?"
  ret i64 17
}

define i64 @"emit.base:__init"() {
entry:
  %f = load i64, ptr @"emit.base:__inited"
  %c = icmp ne i64 %f, 0
  br i1 %c, label %already, label %run
already:
  ret i64 2
run:
  store i64 8, ptr @"emit.base:__inited"
  call i64 @"emit.base:__init_1"()
  call i64 @"emit.base:__init_2"()
  call i64 @"emit.base:__init_3"()
  call i64 @"emit.base:__init_4"()
  call i64 @"emit.base:__init_5"()
  call i64 @"emit.base:__init_6"()
  call i64 @"emit.base:__init_7"()
  call i64 @"emit.base:__init_8"()
  call i64 @"emit.base:__init_9"()
  call i64 @"emit.base:__init_10"()
  call i64 @"emit.base:__init_11"()
  call i64 @"emit.base:__init_12"()
  call i64 @"emit.base:__init_13"()
  call i64 @"emit.base:__init_14"()
  call i64 @"emit.base:__init_15"()
  call i64 @"emit.base:__init_16"()
  call i64 @"emit.base:__init_17"()
  call i64 @"emit.base:__init_18"()
  call i64 @"emit.base:__init_19"()
  call i64 @"emit.base:__init_20"()
  call i64 @"emit.base:__init_21"()
  call i64 @"emit.base:__init_22"()
  call i64 @"emit.base:__init_23"()
  call i64 @"emit.base:__init_24"()
  call i64 @"emit.base:__init_25"()
  call i64 @"emit.base:__init_26"()
  call i64 @"emit.base:__init_27"()
  call i64 @"emit.base:__init_28"()
  call i64 @"emit.base:__init_29"()
  call i64 @"emit.base:__init_30"()
  call i64 @"emit.base:__init_31"()
  call i64 @"emit.base:__init_32"()
  call i64 @"emit.base:__init_33"()
  call i64 @"emit.base:__init_34"()
  call i64 @"emit.base:__init_35"()
  call i64 @"emit.base:__init_36"()
  call i64 @"emit.base:__init_37"()
  call i64 @"emit.base:__init_38"()
  call i64 @"emit.base:__init_39"()
  call i64 @"emit.base:__init_40"()
  call i64 @"emit.base:__init_41"()
  ret i64 2
}
define internal i64 @__apply0(i64 %clos) {
entry:
  %b = and i64 %clos, -8
  %bp = inttoptr i64 %b to ptr
  %code = load i64, ptr %bp
  %fp = inttoptr i64 %code to ptr
  %r = call fastcc i64 %fp(i64 %clos, i64 0, i64 undef, i64 undef, i64 undef, i64 undef, i64 undef, i64 undef, i64 undef, i64 undef, ptr null)
  ret i64 %r
}

define internal i64 @__apply_writer(i64 %clos, i64 %object, i64 %port, i64 %mode, i64 %context) {
entry:
  %b = and i64 %clos, -8
  %bp = inttoptr i64 %b to ptr
  %code = load i64, ptr %bp
  %fp = inttoptr i64 %code to ptr
  %r = call fastcc i64 %fp(i64 %clos, i64 4, i64 %object, i64 %port, i64 %mode, i64 %context, i64 undef, i64 undef, i64 undef, i64 undef, ptr null)
  ret i64 %r
}

