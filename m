Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798277415;
	b=Gwn8ISTOVnMSV6hR3tF2fTuew44aQlJIxJp0AH8q81KVRDfq1isSr4PU/3re6sx9OXcM
	 ZFqYTD7zbvIzqXo4GInOcY7TL5MCC50WHgTaZuYr754Ml+We8M91n6crMqDUIdaDuyJ16
	 R8+OfQK8/cn0Xy0kAKpGS3qwzGfnfF4OHZo2aU+mu+ZG2DljYrKRzpR4wI3geYe6jmVk9
	 NiHORoQyKeMy25n9PTzjkOlUz6RAcHvG8vGi9s+8iuo9m4RCg2NwgZKw5nF2Xu36Ai6Ic
	 UzXDf3cGq5n8MYSAwMJ3Px6MxTdangYNHLYG2ngBRKBsJUzlPr1yn5oCivxmHA+Zlnw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798277415;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Message-ID:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Date;
	bh=kGzERd22OvJ95zDEsHHZeTI7D2lXwLPXuPdaMZVPj8c=;
	b=2umt/h14U3fw8O48rf2igpn9EciXdiZeRio9XAa2k5OQc0vAn+SqYj4QuNQowrlfJGzL
	 reqYkjw7LIEFHfeSgW/2VTC9BOxot93OA17tB9txDuoWWDqSAx8fe0SceKiqfHE/Xt9xb
	 mB5aCohKMU44W9iKYCWAtvPWMQRrKcYQ4CBgHQC7KPNYW7c7ydjAcZ+xezsYYf4QFsym2
	 Ydj9s2VlzTHQ6fn78N6qazg4Oh6iQh8VSOn2aIysaveU966Qqrv2wgPES4NIGh2gc5D1v
	 GFKxVKzoFgtCk+mF5DzJ5wnp9klqujU8hWLC2kfjHke/oD4VEYhxWDWT2kMxZrwKVFg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="K/d1+l7D";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with UTF8SMTPS id E7102606A31A
	for <syzbot@lists.linux.dev>; Sat, 26 Dec 2026 09:30:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=K/d1+l7D
Received: by smtp.kernel.org (Postfix) with UTF8SMTPSA id 698F81F000D9;
	Sat, 26 Dec 2026 09:30:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798277414;
	bh=kGzERd22OvJ95zDEsHHZeTI7D2lXwLPXuPdaMZVPj8c=;
	h=From:To:Cc:Subject:Date;
	b=K/d1+l7D0ioJfbBmVF8h2Altx9vKqvMUzxbA7tUBDy6AMizJL59IxnhfkmOGc7TSZ
	 0rz1e8+Z5yoMi1RGe9f1wjazHgiT8X92/XlC4xaQ5l87P1kCyNlRHHM1VjSHTFANoz
	 ZXtVxj/S/Ys5P+dC3FLObJwMOIN3RjlOBnX6g6/ypVoVA4hFVfjV59JHL4F19i34cu
	 81IfP+Nkjpv8CSpUWvi4356h08/Kpql5qhrJxjYtp3xRgR9QtzZWsNE9tRCIgTk5jA
	 ht6Gkia8B+FXjDW5hY3MR1+QOg74YVQukK/mOF3NH4c7Os2Ur1Vnaei9n+eBAvSyJl
	 BurGiNR0jphOA==
From: "syzbot" <syzbot@kernel.org>
To: syzkaller-upstream-moderation@googlegroups.com
Cc: syzbot@lists.linux.dev
Subject: [PATCH RFC] f2fs: don't call bio_endio() directly in f2fs_inplace_write_data()
Message-ID: <78c7c1e9-5c7d-4ddf-8074-78d73a526954@mail.kernel.org>
X-Mailing-List: syzbot@lists.linux.dev
List-Id: <syzbot.lists.linux.dev>
List-Post: <mailto:syzbot@lists.linux.dev>
List-Help: <mailto:syzbot+help@lists.linux.dev>
List-Subscribe: <mailto:syzbot+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:syzbot+unsubscribe@lists.linux.dev>
List-Owner: <mailto:syzbot+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Date: Sat, 26 Dec 2026 09:30:14 +0000 (UTC)

In f2fs_inplace_write_data(), the drop_bio error path sets bio->bi_status
to BLK_STS_IOERR and calls bio_endio() directly on *(fio->bio) when the
segment type is not a data segment or f2fs_cp_error() is true. However,
*(fio->bio) is only a cached hint whose bio is also queued in
sbi->write_io[DATA][temp].bio_list under io->bio_list_lock, with a separate
reference held by its bio_entry. Helpers such as
f2fs_submit_all_merged_ipu_writes() (for instance via f2fs_balance_fs()
after unlocking a previous folio) or a concurrent
f2fs_submit_merged_ipu_write() can detach, submit, and complete that bio
without clearing *(fio->bio). Calling bio_endio() directly without
synchronizing with bio_list, removing the bio_entry, or releasing the
caller's bio reference can double-complete an already finished bio and hit
VM_BUG_ON_FOLIO(!folio_test_writeback(folio)) in folio_end_writeback().
Even if the bio is still queued, leaving its bio_entry on bio_list causes
it to be submitted later after writeback has already ended, while leaking
the caller's bio reference.

kernel BUG at mm/filemap.c:1701!
folio_end_writeback
f2fs_write_end_bio
f2fs_inplace_write_data
f2fs_do_write_data_page
f2fs_write_single_data_page
f2fs_write_data_pages

Remove the drop_bio path from f2fs_inplace_write_data() and return
-EFSCORRUPTED or -EIO directly on those error checks.

When these checks fail, the current fio->folio has not yet been merged into
*(fio->bio); f2fs_do_write_data_page() ends its writeback and
f2fs_write_single_data_page() redirties and unlocks it. Any folios already
in *(fio->bio) came from earlier iterations that passed validation and
already had their dirty state cleared. The only caller passing a non-NULL
fio->bio is f2fs_write_cache_pages(), which breaks out of its loop on these
errors and flushes and releases the cached bio via
f2fs_submit_merged_ipu_write() under the proper locking and reference
counting rules. This matches the existing error handling in
f2fs_merge_page_bio(), avoids discarding already validated dirty data, and
avoids calling f2fs_stop_checkpoint() for F2FS_WB_CP_DATA folios on an
incorrect segment type error.

Fixes: 955772787667 ("f2fs: drop inplace IO if fs status is abnormal")

Fixes: 955772787667 ("f2fs: drop inplace IO if fs status is abnormal")
Assisted-by: Gemini:gemini-helium Gemini:gemini-4-carbon syzbot
Reported-by: syzbot+3ab5e3fc8285cd1409aa@syzkaller.appspotmail.com
Closes: https://syzkaller.appspot.com/bug?extid=3ab5e3fc8285cd1409aa
Link: https://syzkaller.appspot.com/ai_job?id=6540ee9d-1ada-41af-ae22-48ac930c71fa
To: "Chao Yu" <chao@kernel.org>
To: "Jaegeuk Kim" <jaegeuk@kernel.org>
To: <linux-f2fs-devel@lists.sourceforge.net>
To: "Chao Yu" <yuchao0@huawei.com>

---
diff --git a/fs/f2fs/segment.c b/fs/f2fs/segment.c
index 43f400715..03e58c421 100644
--- a/fs/f2fs/segment.c
+++ b/fs/f2fs/segment.c
@@ -4272,15 +4272,12 @@ int f2fs_inplace_write_data(struct f2fs_io_info *fio)
 		set_sbi_flag(sbi, SBI_NEED_FSCK);
 		f2fs_warn(sbi, "%s: incorrect segment(%u) type, run fsck to fix.",
 			  __func__, segno);
-		err = -EFSCORRUPTED;
 		f2fs_handle_error(sbi, ERROR_INCONSISTENT_SUM_TYPE);
-		goto drop_bio;
+		return -EFSCORRUPTED;
 	}
 
-	if (f2fs_cp_error(sbi)) {
-		err = -EIO;
-		goto drop_bio;
-	}
+	if (f2fs_cp_error(sbi))
+		return -EIO;
 
 	if (fio->meta_gc)
 		f2fs_truncate_meta_caches(sbi, fio->new_blkaddr, 1);
@@ -4299,15 +4296,6 @@ int f2fs_inplace_write_data(struct f2fs_io_info *fio)
 						fio->io_type, F2FS_BLKSIZE(fio->sbi));
 	}
 
-	return err;
-drop_bio:
-	if (fio->bio && *(fio->bio)) {
-		struct bio *bio = *(fio->bio);
-
-		bio->bi_status = BLK_STS_IOERR;
-		bio_endio(bio);
-		*(fio->bio) = NULL;
-	}
 	return err;
 }
 


base-commit: 87b69755cfd30f028f8f8822a7f1ea88036f7d88
-- 
This is an AI-generated patch subject to moderation.
Reply with '#syz upstream' to Sign-off the patch as a human author
and send it to the upstream kernel mailing lists.
Reply with '#syz reject' to reject it ('#syz unreject' to undo).
Reply with '#syz hold' to stop reporting the bug further ('#syz unhold' to undo).

See https://goo.gle/syzbot-ai-patches for information about AI-generated patches.
You can comment on the patch as usual, syzbot will try to address
the comments and send a new version of the patch if necessary.
syzbot engineers can be reached at syzkaller@googlegroups.com.
