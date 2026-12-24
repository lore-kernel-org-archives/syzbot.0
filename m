Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798130217;
	b=P6KxRdpgHOWDEjzn9tACTvDzWtj1xMJ7ZUc4n1zdJNhQGrAqKtnwV7aMvTGLyBxz9ywc
	 3LwA75GHSon/BlCUnwZba9KhhPbGtVllCtwFJyodxGbKhbbfXoP5MLUvreANSi2LmWNYk
	 mMdnPqSin5q66Yg4aaovlC9keaYeH2Ux66iLAOpLMSRn5cJSQkqfCYdgItUs+ImbUrsPQ
	 lWb83CYda3OrpsrImX0tbC0/GOXNJt2LxekxLzOe/WVK3MK/9SwfR6DOG5CIINy+tgivI
	 lddEn14q9ANosC6cWaWpo5v3RJWEB86Abd6gJ5Fic4WaDEd/kMIwANZHjd5YmCQ6CRQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798130217;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Message-ID:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Date;
	bh=wqP19Cgppo4Ev5ECmEoRH4JKFuBDmJQNIg9KmQ6vGA8=;
	b=WtTXtA+esu8bvYb6Ers4amErKY1KP48ee2LC2thtsDwg6IOp9ncs9DtgPSJ42ZG/EVac
	 k5kJqetOwmRVWDZJw/lc4h3GNn3mOizpnQ50rYSUJdWzEwxTOpinOtyR8kqlUYzdEaNmB
	 KO/eYdNeDPOati+LB0HtEH2Fs5LcEbAvvrkMiNij9dhc8EPUPAT27EiRDPwYnbopFmjg7
	 6QVc+DcA2g07L1kLXyYUFT42OV/1qYGqQdFea48+jE6Kjr24M+G0lEWD7Fwz7M9ByK++4
	 C5NSaFGhcddy06AULclmnEsnXcbV9p6PJqpazD1pPJGfBq7YqpRkMsCu1jQ/In90SJA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="mRDT1j/G";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with UTF8SMTPS id 77FDE606A31F
	for <syzbot@lists.linux.dev>; Thu, 24 Dec 2026 16:36:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mRDT1j/G
Received: by smtp.kernel.org (Postfix) with UTF8SMTPSA id 136911F000DA;
	Thu, 24 Dec 2026 16:36:57 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798130217;
	bh=wqP19Cgppo4Ev5ECmEoRH4JKFuBDmJQNIg9KmQ6vGA8=;
	h=From:To:Cc:Subject:Date;
	b=mRDT1j/GShcf8gXjM+LIm2DBLXWWJUfjei9zNGkFmSpAreOW+u5vEOhl6mBpsM4Tx
	 WrC2eRRn5KyOFweNdzEHIS2miIUffS/XLWGCFANOm8szzw4uJf/eYuf/soZWAHmFII
	 L6TilAxkjgGNpJjLwAOaga66rwZt8ogRbviPrapcce7Ylk+c2We5S5tfM95+LKGKhO
	 IfRYQHbFojJJrYmt+wVdHS5eVPsIMoW976xmUU5/PbttHlLwiMOi1RpMVccwv4apPE
	 KonEiiv1dpZ8gFdfbZELv2zYbQo+bdI3m+x8RavfRQhPHY9pF20SJD4/+gblSy+lsP
	 uwL53+mzMvGUg==
From: "syzbot" <syzbot@kernel.org>
To: syzkaller-upstream-moderation@googlegroups.com
Cc: syzbot@lists.linux.dev
Subject: [PATCH RFC] xfs: initialize bb_crc in __xfs_btree_init_block()
Message-ID: <469524f6-1387-4ecb-9c28-5a29bd96fa6e@mail.kernel.org>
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
Date: Thu, 24 Dec 2026 16:36:57 +0000 (UTC)

__xfs_btree_init_block() initializes every field of a CRC-enabled struct
xfs_btree_block header except bb_crc, leaving 4 bytes uninitialized. For
buffer-backed on-disk btree blocks this is masked because new buffers are
zeroed and write verifiers compute bb_crc before writeback. However,
in-core inode fork btree root buffers (ifp->if_broot) are allocated without
__GFP_ZERO in xfs_broot_alloc() and xfs_broot_realloc() and do not pass
through a buffer write verifier. When a fork is logged via
xfs_inode_item_format_attr_fork() or xfs_inode_item_format_data_fork(),
xlog_format_copy() copies the entire if_broot buffer verbatim into the
journal, writing those 4 uninitialized bytes to the underlying block device
and leaking them when userspace reads the device, triggering a KMSAN
kernel-infoleak.

Zero-initialize bb_crc in both the long-pointer and short-pointer CRC
branches of __xfs_btree_init_block(), matching how bb_lsn and bb_pad are
already initialized. Because neither struct xfs_btree_block_lhdr nor struct
xfs_btree_block_shdr has padding holes, this ensures the full header is
initialized for all callers without risking overwriting adjacent keys or
records.

Fixes: ee1a47ab0e77 ("xfs: add support for large btree blocks")

Fixes: ee1a47ab0e77 ("xfs: add support for large btree blocks")
Assisted-by: Gemini:gemini-helium Gemini:gemini-4-carbon Gemini:gemini-3.8-flash syzbot
Reported-by: syzbot+424772d09f97061d5ad4@syzkaller.appspotmail.com
Closes: https://syzkaller.appspot.com/bug?extid=424772d09f97061d5ad4
Link: https://syzkaller.appspot.com/ai_job?id=84bb9efe-6223-46ce-b96f-f19354603169
To: "Carlos Maiolino" <cem@kernel.org>
To: <linux-xfs@vger.kernel.org>
To: "Christoph Hellwig" <hch@lst.de>
Cc: "Brian Foster" <bfoster@redhat.com>
Cc: "Darrick J. Wong" <djwong@kernel.org>
Cc: "Kefeng Wang" <wangkefeng.wang@huawei.com>

---
diff --git a/fs/xfs/libxfs/xfs_btree.c b/fs/xfs/libxfs/xfs_btree.c
index 5d1d73f99..476f51bf0 100644
--- a/fs/xfs/libxfs/xfs_btree.c
+++ b/fs/xfs/libxfs/xfs_btree.c
@@ -1256,6 +1256,7 @@ __xfs_btree_init_block(
 			uuid_copy(&buf->bb_u.l.bb_uuid, &mp->m_sb.sb_meta_uuid);
 			buf->bb_u.l.bb_pad = 0;
 			buf->bb_u.l.bb_lsn = 0;
+			buf->bb_u.l.bb_crc = 0;
 		}
 	} else {
 		buf->bb_u.s.bb_leftsib = cpu_to_be32(NULLAGBLOCK);
@@ -1266,6 +1267,7 @@ __xfs_btree_init_block(
 			buf->bb_u.s.bb_owner = cpu_to_be32((__u32)owner);
 			uuid_copy(&buf->bb_u.s.bb_uuid, &mp->m_sb.sb_meta_uuid);
 			buf->bb_u.s.bb_lsn = 0;
+			buf->bb_u.s.bb_crc = 0;
 		}
 	}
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
