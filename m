Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798239436;
	b=V6kdvntNhgQ6Uaqas095fv1R1hzHWgoMnVf/ANjm7wuvRo55cd8yWCB8/Ccu3fTdTYu/
	 eQWXIdlC8YPLHpiCjhjff5Rx0hyn6DGm01Yinql+92FgUiG1cMUQE0yiRpgssXi2hIm+1
	 eXHb8/NZOyCOQOOCu9zWv/dQgQm/SZYhKgPTKFZFFNrBC8eaqm7DT9dcd/7PfusYQ6H/Z
	 bTLqnsONzXH39LgkaWsWSqFcB6h9eX+XN5P1EjPAhNlUb5kdG7Py9wHGnWKxl9bzwsqoj
	 PkN5I1m+LwbE1apAJL3GA46G9iXaAEaMHIe3nravZiAmU+MwkEKMuiURN9fXbajcQLA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798239436;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Message-ID:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Date;
	bh=2zAaY+ejYlPn/+Vf9Hqxiucy1gM2OZLjaiLepVAI7D8=;
	b=GnD7n8zWJ6aLsU+oBuezNK7dNsgY4AOq4KU8o4UQchcq0iZpvhx9M43ep/gm9BgXKBzA
	 0N/dS96/Hoz570fXK/iQORIoGfm9B1hjEnyyiDzFTP0bmJ1E8tk+q2Dni1egIIfoGH+mB
	 +7QJuhHNMv6OKoTpwt0l79F5WzK9RYhAUSQ6aYX2WpVH4oc4ne6kxTFyQQvxueG3xJ7qD
	 +L9Sd/wWwVoQViBe20l3oGAcywlYEZjn0M8Qe7hcFVpLypAN0G1JSzIvuUj01KTy0HA14
	 e9yknEdPMOUvFuJj1wRn27WzKp6MydrIjnvSQVhmD9KNcOTOseFy1strc/e/v089ZKA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=iEqeaMC7;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with UTF8SMTPS id 0C051606A31A
	for <syzbot@lists.linux.dev>; Fri, 25 Dec 2026 22:57:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=iEqeaMC7
Received: by smtp.kernel.org (Postfix) with UTF8SMTPSA id B3DE21F000D9;
	Fri, 25 Dec 2026 22:57:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798239435;
	bh=2zAaY+ejYlPn/+Vf9Hqxiucy1gM2OZLjaiLepVAI7D8=;
	h=From:To:Cc:Subject:Date;
	b=iEqeaMC75kzHvJtog1FXE4EeP/4sdgPtTpOe5yC0me88MUUm2odJ7mz9Mdshs/O6C
	 5WApjIDQjxpEGfDl9QkEC3ZfX1rVSKaCWW8sPP7a3OgK2pgqz5kSAhGgm1S3utJT06
	 AjZx8DEcj0uCp+89wKY7JmkY6mamoCKZbY2eYwkUBJgP6x4EyOY8/zH/Zk8jjCPC3a
	 dhQJ4Aai60hCtJLNRilE+AioPFNgg0rA9B4ys8QCzWqP/nVYLoxj+2Bn9BliwuF20X
	 VV0t/6dTr1j0pY36ccUFsZnTOwJjwwzQdVJQgR9Ii/Ezj9wO82VShbEysfEc10tEEd
	 XN78QRjOAOwwg==
From: "syzbot" <syzbot@kernel.org>
To: syzkaller-upstream-moderation@googlegroups.com
Cc: syzbot@lists.linux.dev
Subject: [PATCH RFC] jfs: fix dtroot out-of-bounds corruption and lbmRead() race
Message-ID: <056f09a6-878d-4ad8-9520-6dc4b41abac9@mail.kernel.org>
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
Date: Fri, 25 Dec 2026 22:57:15 +0000 (UTC)

A corrupted JFS inline directory root (dtroot_t, embedded in struct
jfs_inode_info ahead of vfs_inode) can pass check_dtroot() with invalid
header flags, a slot index of 0 (the header), a slot aliased with the last
freelist entry, or overlapping continuation slots. Because of this, freecnt
+ nextindex can exceed the 8-entry dtroot_t.header.stbl[] array. During
subsequent insertions, dtInsert() only checked freecnt without checking
stbl capacity, allowing dtInsertEntry() to overflow stbl[] into slot[1].
When jfs_readdir() and add_missing_indices() later process the root page
(bn == 0), they only check stbl[i] < 0 with no upper bound against
DTROOTMAXSLOT (9), so an out-of-bounds stbl[] value such as 11 indexes past
i_dtroot into vfs_inode.i_security and overwrites its upper 32 bits with a
32-bit directory index. On unmount, __destroy_inode() passes the corrupted
i_security pointer through security_inode_free() to call_rcu(), causing a
general protection fault in rcu_do_enqueue().

Fix the directory B+-tree validation and runtime bounds checks in
fs/jfs/jfs_dtree.c. Add dt_valid_slot() to require slot indices in
[DTENTRYSTART, maxslot) using DTROOTMAXSLOT for bn == 0 and DTPAGEMAXSLOT
otherwise, and apply it in dtSearch(), add_missing_indices(), jfs_readdir()
(for both stbl[] entries and continuation slots), and dtReadFirst() (also
checking nextindex == 0). Trigger splits in dtInsert() and dtSplitUp() when
a BT_ROOT page reaches ARRAY_SIZE(((dtroot_t *)p)->header.stbl), and add
the missing DT_PUTPAGE() on the freelist == 0 error path in dtInsert().
Consolidate slot validation into check_dtree_slots() and harden
check_dtroot() and check_dtpage() to validate header.flag against BT_TYPE,
mark and check every freelist slot including the final one, disallow
slot[0] and duplicate stbl entries, validate entry continuation chains, and
(in check_dtpage()) require stblindex >= DTENTRYSTART and reserve stbl
slots in the bitmap.

When the stricter check_dtroot() rejects a corrupt root directory during
mount, error unwinding calls lmLogShutdown() and exposes a synchronization
bug in lbmRead() in fs/jfs/jfs_logmgr.c. Previously, lbmRead() waited with
an unlocked wait_event(bp->l_ioevent, (bp->l_flag != lbmREAD)) and always
returned 0. Because lbmIODone() sets lbmERROR before clearing lbmREAD and
wakes waiters before setting lbmDONE, lbmRead() could return while
lbmIODone() was still running, allowing a subsequent lbmDirectWrite() to
overwrite bp->l_flag and cause premature buffer freeing and use-after-free.
Serialize lbmRead() with LCACHE_LOCK and LCACHE_SLEEP_COND waiting for
lbmDONE, and on lbmERROR release the buffer with lbmfree(), clear *bpp, and
return -EIO so callers do not use or leak the failed buffer.

Fixes: 1da177e4c3f4 ("Linux-2.6.12-rc2")
Assisted-by: Gemini:gemini-helium Gemini:gemini-4-carbon Gemini:gemini-3.8-flash syzbot
Reported-by: syzbot+1544a290a0eed91f55ab@syzkaller.appspotmail.com
Closes: https://syzkaller.appspot.com/bug?extid=1544a290a0eed91f55ab
Link: https://syzkaller.appspot.com/ai_job?id=98ef4559-f648-4db6-9282-eb693c719963
To: <jfs-discussion@lists.sourceforge.net>
To: "Dave Kleikamp" <shaggy@kernel.org>
To: "Linus Torvalds" <torvalds@ppc970.osdl.org>
Cc: "Arnd Bergmann" <arnd@arndb.de>
Cc: "Christian Brauner (Amutable)" <brauner@kernel.org>
Cc: "Edward Adam Davis" <eadavis@qq.com>
Cc: "Helen Koike" <koike@igalia.com>
Cc: "Mike Rapoport (Microsoft)" <rppt@kernel.org>
Cc: "Yun Zhou" <yun.zhou@windriver.com>

---
diff --git a/fs/jfs/jfs_dtree.c b/fs/jfs/jfs_dtree.c
index 8ce6e4458..520c92b59 100644
--- a/fs/jfs/jfs_dtree.c
+++ b/fs/jfs/jfs_dtree.c
@@ -128,6 +128,13 @@ do {									\
 /* for consistency */
 #define DT_PUTPAGE(MP) BT_PUTPAGE(MP)
 
+static inline bool dt_valid_slot(s64 bn, int slot)
+{
+	int maxslot = bn ? DTPAGEMAXSLOT : DTROOTMAXSLOT;
+
+	return slot >= DTENTRYSTART && slot < maxslot;
+}
+
 #define DT_GETSEARCH(IP, LEAF, BN, MP, P, INDEX) \
 	BT_GETSEARCH(IP, LEAF, BN, MP, dtpage_t, P, INDEX, i_dtroot)
 
@@ -631,7 +638,7 @@ int dtSearch(struct inode *ip, struct component_name * key, ino_t * data,
 		for (base = 0, lim = p->header.nextindex; lim; lim >>= 1) {
 			index = base + (lim >> 1);
 
-			if (stbl[index] < 0) {
+			if (!dt_valid_slot(bn, stbl[index])) {
 				rc = -EIO;
 				goto out;
 			}
@@ -832,8 +839,10 @@ int dtInsert(tid_t tid, struct inode *ip,
 	 * the full page.
 	 */
 	DT_GETSEARCH(ip, btstack->top, bn, mp, p, index);
-	if (p->header.freelist == 0)
+	if (p->header.freelist == 0) {
+		DT_PUTPAGE(mp);
 		return -EINVAL;
+	}
 
 	/*
 	 *	insert entry for new key
@@ -859,7 +868,9 @@ int dtInsert(tid_t tid, struct inode *ip,
 	 *
 	 * dtSplitUp() will insert the entry and unpin the leaf page.
 	 */
-	if (n > p->header.freecnt) {
+	if (n > p->header.freecnt ||
+	    ((p->header.flag & BT_ROOT) &&
+	     p->header.nextindex >= ARRAY_SIZE(((dtroot_t *)p)->header.stbl))) {
 		split.mp = mp;
 		split.index = index;
 		split.nslot = n;
@@ -1222,7 +1233,10 @@ static int dtSplitUp(tid_t tid,
 		/*
 		 * parent page is full - split the parent page
 		 */
-		if (n > sp->header.freecnt) {
+		if (n > sp->header.freecnt ||
+		    ((sp->header.flag & BT_ROOT) &&
+		     sp->header.nextindex >=
+		     ARRAY_SIZE(((dtroot_t *)sp)->header.stbl))) {
 			/* init for parent page split */
 			split->mp = smp;
 			split->index = skip;	/* index at insert */
@@ -2644,7 +2658,7 @@ static int add_missing_indices(struct inode *inode, s64 bn)
 
 	stbl = DT_GETSTBL(p);
 	for (i = 0; i < p->header.nextindex; i++) {
-		if (stbl[i] < 0) {
+		if (!dt_valid_slot(bn, stbl[i])) {
 			jfs_err("jfs: add_missing_indices: Invalid stbl[%d] = %d for inode %ld, block = %lld",
 				i, stbl[i], (long)inode->i_ino, (long long)bn);
 			rc = -EIO;
@@ -2900,7 +2914,7 @@ int jfs_readdir(struct file *file, struct dir_context *ctx)
 		stbl = DT_GETSTBL(p);
 
 		for (i = index; i < p->header.nextindex; i++) {
-			if (stbl[i] < 0) {
+			if (!dt_valid_slot(bn, stbl[i])) {
 				jfs_err("JFS: Invalid stbl[%d] = %d for inode %ld, block = %lld",
 					i, stbl[i], (long)ip->i_ino, (long long)bn);
 				kfree(dirent_buf);
@@ -2967,7 +2981,16 @@ int jfs_readdir(struct file *file, struct dir_context *ctx)
 
 			/* copy name in the additional segment(s) */
 			next = d->next;
-			while (next >= 0) {
+			while (next != -1) {
+				if (!dt_valid_slot(bn, next)) {
+					jfs_error(ip->i_sb,
+						  "JFS:Dtree error: ino = %ld, bn=%lld, next = %d\n",
+						  (long)ip->i_ino,
+						  (long long)bn, next);
+					kfree(dirent_buf);
+					DT_PUTPAGE(mp);
+					return -EIO;
+				}
 				t = (struct dtslot *) & p->slot[next];
 				name_ptr += outlen;
 				d_namleft -= len;
@@ -3105,7 +3128,7 @@ static int dtReadFirst(struct inode *ip, struct btstack * btstack)
 		/* get the leftmost entry */
 		stbl = DT_GETSTBL(p);
 
-		if (stbl[0] < 0) {
+		if (p->header.nextindex == 0 || !dt_valid_slot(bn, stbl[0])) {
 			DT_PUTPAGE(mp);
 			jfs_error(ip->i_sb, "stbl[0] out of bound\n");
 			return -EIO;
@@ -4295,189 +4318,161 @@ int dtModify(tid_t tid, struct inode *ip,
 	return 0;
 }
 
-bool check_dtroot(dtroot_t *p)
+static bool check_dtree_slots(struct dtslot *slot, u8 flag, s8 *stbl,
+			      u8 nextindex, s8 freecnt, s8 freelist,
+			      int maxslot, unsigned long *bitmap,
+			      const char *type)
 {
-	DECLARE_BITMAP(bitmap, DTROOTMAXSLOT) = {0};
 	int i;
 
-	/* freecnt cannot be negative or exceed DTROOTMAXSLOT-1
+	/* freecnt cannot be negative or exceed maxslot - 1
 	 * (since slot[0] is occupied by the header).
 	 */
-	if (unlikely(p->header.freecnt < 0 ||
-				p->header.freecnt > DTROOTMAXSLOT - 1)) {
-		jfs_err("Bad freecnt:%d in dtroot\n", p->header.freecnt);
+	if (unlikely(freecnt < 0 || freecnt > maxslot - 1)) {
+		jfs_err("Bad freecnt:%d in %s\n", freecnt, type);
 		return false;
-	} else if (p->header.freecnt == 0) {
+	} else if (freecnt == 0) {
 		/* No free slots: freelist must be -1 */
-		if (unlikely(p->header.freelist != -1)) {
-			jfs_err("freecnt=0, but freelist=%d in dtroot\n",
-					p->header.freelist);
+		if (unlikely(freelist != -1)) {
+			jfs_err("freecnt=0, but freelist=%d in %s\n",
+				freelist, type);
 			return false;
 		}
 	} else {
-		int fsi, i;
-		/* When there are free slots, freelist must be a valid slot index in
-		 * 1~DTROOTMAXSLOT-1(since slot[0] is occupied by the header).
-		 */
-		if (unlikely(p->header.freelist < 1 ||
-					p->header.freelist >= DTROOTMAXSLOT)) {
-			jfs_err("Bad freelist:%d in dtroot\n", p->header.freelist);
-			return false;
-		}
+		int fsi = freelist;
 
-		/* Traverse the free list to check validity of all node indices */
-		fsi = p->header.freelist;
-		for (i = 0; i < p->header.freecnt - 1; i++) {
-			/* Check for duplicate indices in the free list */
-			if (unlikely(__test_and_set_bit(fsi, bitmap))) {
-				jfs_err("duplicate index%d in slot in dtroot\n", fsi);
+		/* Traverse the free list, marking every free slot in bitmap */
+		for (i = 0; i < freecnt; i++) {
+			if (unlikely(fsi < DTENTRYSTART || fsi >= maxslot)) {
+				jfs_err("Bad freelist index:%d in %s\n",
+					fsi, type);
 				return false;
 			}
-			fsi = p->slot[fsi].next;
-
-			/* Ensure the next slot index in the free list is valid */
-			if (unlikely(fsi < 1 || fsi >= DTROOTMAXSLOT)) {
-				jfs_err("Bad index:%d in slot in dtroot\n", fsi);
+			if (unlikely(__test_and_set_bit(fsi, bitmap))) {
+				jfs_err("Duplicate index:%d in freelist in %s\n",
+					fsi, type);
 				return false;
 			}
+			fsi = slot[fsi].next;
 		}
 
 		/* The last node in the free list must terminate with next = -1 */
-		if (unlikely(p->slot[fsi].next != -1)) {
-			jfs_err("Bad next:%d of the last slot in dtroot\n",
-					p->slot[fsi].next);
+		if (unlikely(fsi != -1)) {
+			jfs_err("Bad next:%d of the last slot in %s\n",
+				fsi, type);
 			return false;
 		}
 	}
 
-	/* Validate nextindex (next free entry index in stbl)
-	 * stbl array has size 8 (indices 0~7).
-	 * It may get set to 8 when the last free slot has been filled.
+	/* Validate stbl entries and their continuation slot chains:
+	 * valid data slot range is DTENTRYSTART..maxslot-1 (slot[0] is header).
 	 */
-	if (unlikely(p->header.nextindex > ARRAY_SIZE(p->header.stbl))) {
-		jfs_err("Bad nextindex:%d in dtroot\n", p->header.nextindex);
-		return false;
-	}
-
-	/* Validate index validity of stbl array (8 elements)
-	 * Each entry in stbl is a slot index, with valid range: -1 (invalid)
-	 * or 0~8 (slot[0]~slot[8])
-	 */
-	for (i = 0; i < p->header.nextindex; i++) {
-		int idx = p->header.stbl[i];
+	for (i = 0; i < nextindex; i++) {
+		int idx = stbl[i];
+		int next;
 
-		if (unlikely(idx < 0 || idx >= 9)) {
-			jfs_err("Bad index:%d of stbl[%d] in dtroot\n", idx, i);
-			return false; /* stbl entry points out of slot array range */
+		if (unlikely(idx < DTENTRYSTART || idx >= maxslot)) {
+			jfs_err("Bad index:%d of stbl[%d] in %s\n",
+				idx, i, type);
+			return false;
 		}
 
-		/* Check for duplicate valid indices (skip check for idx=0) */
-		if (unlikely(idx && __test_and_set_bit(idx, bitmap))) {
-			jfs_err("Duplicate index:%d in stbl in dtroot\n", idx);
+		if (unlikely(__test_and_set_bit(idx, bitmap))) {
+			jfs_err("Duplicate index:%d in stbl in %s\n",
+				idx, type);
 			return false;
 		}
+
+		if (flag & BT_LEAF)
+			next = ((struct ldtentry *)&slot[idx])->next;
+		else
+			next = ((struct idtentry *)&slot[idx])->next;
+
+		while (next != -1) {
+			if (unlikely(next < DTENTRYSTART || next >= maxslot)) {
+				jfs_err("Bad next:%d of stbl[%d] in %s\n",
+					next, i, type);
+				return false;
+			}
+			if (unlikely(__test_and_set_bit(next, bitmap))) {
+				jfs_err("Duplicate continuation slot:%d in %s\n",
+					next, type);
+				return false;
+			}
+			next = slot[next].next;
+		}
 	}
 
 	return true;
 }
 
+bool check_dtroot(dtroot_t *p)
+{
+	DECLARE_BITMAP(bitmap, DTROOTMAXSLOT) = {0};
+
+	if (unlikely((p->header.flag & BT_TYPE) != (BT_ROOT | BT_LEAF) &&
+		     (p->header.flag & BT_TYPE) != (BT_ROOT | BT_INTERNAL))) {
+		jfs_err("Bad flag:0x%x in dtroot\n", p->header.flag);
+		return false;
+	}
+
+	/* Validate nextindex (next free entry index in stbl)
+	 * stbl array has size 8 (indices 0~7).
+	 * It may get set to 8 when the last free slot has been filled.
+	 */
+	if (unlikely(p->header.nextindex > ARRAY_SIZE(p->header.stbl))) {
+		jfs_err("Bad nextindex:%d in dtroot\n", p->header.nextindex);
+		return false;
+	}
+
+	return check_dtree_slots(p->slot, p->header.flag, p->header.stbl,
+				 p->header.nextindex, p->header.freecnt,
+				 p->header.freelist, DTROOTMAXSLOT, bitmap,
+				 "dtroot");
+}
+
 bool check_dtpage(dtpage_t *p)
 {
 	DECLARE_BITMAP(bitmap, DTPAGEMAXSLOT) = {0};
 	const int stblsize = ((PSIZE >> L2DTSLOTSIZE) + 31) >> L2DTSLOTSIZE;
 	int i;
 
+	if (unlikely((p->header.flag & BT_TYPE) != BT_LEAF &&
+		     (p->header.flag & BT_TYPE) != BT_INTERNAL)) {
+		jfs_err("Bad flag:0x%x in dtpage\n", p->header.flag);
+		return false;
+	}
+
 	/* Validate maxslot (maximum number of slots in the page)
 	 * dtpage_t slot array is defined to hold up to DTPAGEMAXSLOT (128) slots
 	 */
 	if (unlikely(p->header.maxslot != DTPAGEMAXSLOT)) {
 		jfs_err("Bad maxslot:%d in dtpage (expected %d)\n",
-				p->header.maxslot, DTPAGEMAXSLOT);
+			p->header.maxslot, DTPAGEMAXSLOT);
 		return false;
 	}
 
-	/* freecnt cannot be negative or exceed DTPAGEMAXSLOT-1
-	 * (since slot[0] is occupied by the header).
-	 */
-	if (unlikely(p->header.freecnt < 0 ||
-				p->header.freecnt > DTPAGEMAXSLOT - 1)) {
-		jfs_err("Bad freecnt:%d in dtpage\n", p->header.freecnt);
-		return false;
-	} else if (p->header.freecnt == 0) {
-		/* No free slots: freelist must be -1 */
-		if (unlikely(p->header.freelist != -1)) {
-			jfs_err("freecnt=0 but freelist=%d in dtpage\n",
-					p->header.freelist);
-			return false;
-		}
-	} else {
-		int fsi;
-
-		if (unlikely(p->header.freelist < 1)) {
-			jfs_err("Bad freelist:%d in dtpage\n", p->header.freelist);
-			return false;
-		}
-
-		/* Traverse the free list to check validity of all node indices */
-		fsi = p->header.freelist;
-		for (i = 0; i < p->header.freecnt - 1; i++) {
-			/* Check for duplicate indices in the free list */
-			if (unlikely(__test_and_set_bit(fsi, bitmap))) {
-				jfs_err("duplicate index%d in slot in dtpage\n", fsi);
-				return false;
-			}
-			fsi = p->slot[fsi].next;
-
-			/* Ensure the next slot index in the free list is valid */
-			if (unlikely(fsi < 1 || fsi >= DTPAGEMAXSLOT)) {
-				jfs_err("Bad index:%d in slot in dtpage\n", fsi);
-				return false;
-			}
-		}
-
-		/* The last node in the free list must terminate with next = -1 */
-		if (unlikely(p->slot[fsi].next != -1)) {
-			jfs_err("Bad next:%d of the last slot in dtpage\n",
-					p->slot[fsi].next);
-			return false;
-		}
-	}
-
-	/* stbl must be little then DTPAGEMAXSLOT */
-	if (unlikely(p->header.stblindex >= DTPAGEMAXSLOT - stblsize)) {
+	/* stbl must lie within valid data slots */
+	if (unlikely(p->header.stblindex < DTENTRYSTART ||
+		     p->header.stblindex >= DTPAGEMAXSLOT - stblsize)) {
 		jfs_err("Bad stblindex:%d in dtpage (stbl size %d)\n",
-				p->header.stblindex, stblsize);
+			p->header.stblindex, stblsize);
 		return false;
 	}
 
-	/* nextindex must be little then stblsize*32 */
+	/* Reserve stbl slots so freelist and entries cannot alias them */
+	for (i = p->header.stblindex; i < p->header.stblindex + stblsize; i++)
+		__set_bit(i, bitmap);
+
+	/* nextindex must be less than or equal to stblsize*32 */
 	if (unlikely(p->header.nextindex > (stblsize << L2DTSLOTSIZE))) {
 		jfs_err("Bad nextindex:%d in dtpage (stbl size %d)\n",
-				p->header.nextindex, stblsize);
+			p->header.nextindex, stblsize);
 		return false;
 	}
 
-	/* Validate stbl entries
-	 * Each entry is a slot index, valid range: -1 (invalid) or
-	 * [0, nextindex-1] (valid data slots)
-	 * (stblindex and higher slots are reserved for stbl itself)
-	 */
-	for (i = 0; i < p->header.nextindex; i++) {
-		int idx = DT_GETSTBL(p)[i];
-
-		/* Check if index is out of valid data slot range */
-		if (unlikely(idx < 1 || idx >= DTPAGEMAXSLOT)) {
-			jfs_err("Bad stbl[%d] index:%d (stblindex %d) in dtpage\n",
-					i, idx, p->header.stblindex);
-			return false;
-		}
-
-		/* Check for duplicate valid indices (skip -1) */
-		if (unlikely(__test_and_set_bit(idx, bitmap))) {
-			jfs_err("Duplicate index:%d in stbl of dtpage\n", idx);
-			return false;
-		}
-	}
-
-	return true;
+	return check_dtree_slots(p->slot, p->header.flag, DT_GETSTBL(p),
+				 p->header.nextindex, p->header.freecnt,
+				 p->header.freelist, DTPAGEMAXSLOT, bitmap,
+				 "dtpage");
 }
diff --git a/fs/jfs/jfs_logmgr.c b/fs/jfs/jfs_logmgr.c
index 306165e61..f476734ee 100644
--- a/fs/jfs/jfs_logmgr.c
+++ b/fs/jfs/jfs_logmgr.c
@@ -1960,6 +1960,8 @@ static int lbmRead(struct jfs_log * log, int pn, struct lbuf ** bpp)
 {
 	struct bio *bio;
 	struct lbuf *bp;
+	unsigned long flags;
+	int rc;
 
 	/*
 	 * allocate a log buffer
@@ -1984,9 +1986,16 @@ static int lbmRead(struct jfs_log * log, int pn, struct lbuf ** bpp)
 		submit_bio(bio);
 	}
 
-	wait_event(bp->l_ioevent, (bp->l_flag != lbmREAD));
+	LCACHE_LOCK(flags);
+	LCACHE_SLEEP_COND(bp->l_ioevent, (bp->l_flag & lbmDONE), flags);
+	rc = (bp->l_flag & lbmERROR) ? -EIO : 0;
+	if (rc) {
+		lbmfree(bp);
+		*bpp = NULL;
+	}
+	LCACHE_UNLOCK(flags);
 
-	return 0;
+	return rc;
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
