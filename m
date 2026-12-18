Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.210.50
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797634506;
	b=Em9HYBbFpdlUbpsA/HngPjBp+WV+BrdG9aPgB7x74lnEkkl02O8vrPsboO+f+AaCoKzI
	 JfXMVB11iFiI0tI0KSYj9e6W+tKTpdtfDoXAosC/wKUBWj8WhS0HY/Rf5RaEIb6rKQSrL
	 4x/nSrsIR6g5Z6ZSVkn3GnrCNm0VE06awUCMxaKIV77rwaexrepIFV6PUsq1/CByegNgM
	 am5o3qm681X2mnqWhbD9pghN9E6rlBnmRjYLHYiTxqH5tSlZIQHVzrw7DczF0mf4ZSSgy
	 rca+d9irBSo+LRWYUjEnqNsZrvfFaLBMlr9Ke0bRJkqFTfUxSdlVxDQBuCmfjS1jaMQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797634506;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=DXBuzYNOqFaK+MhyGgVzZodEuEWj3f3tKukPaqcp9wg=;
	b=okDh8q2dXBBAoY66sqOlEjyjMhi17bZxiDqGk/L2i9+pac7Uz3n6bSZSRHb2faxTenOO
	 ErGm8Bh8s93SkizAQ7Rq8vtnFEY0QXPmZWgJjihIuG59btoze+HngydqX+3l8uFP0i4vB
	 boAPH6TsFlRWI5/gFh/yJUoS0w8ZjH47LQANb0cJw9kp+MLGMzy1lyV6SgPt4CyWxTmLJ
	 /0R3f3YDXbxFXghpKY5lVF/ZIiDxHoEAVmN8KySWWW+cJdabdoNYL6kC944ldsHehMx4g
	 zCPRYJYkZLNhkMcb4MG0R7vtwM1bqt8q6qfe3jmrHfq3IYSZIZPuWDnmiokzbVvtARQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=WRImox+r;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.210.50
Received: from mail-ot1-f50.google.com (mail-ot1-f50.google.com [209.85.210.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C6427606A32D
	for <syzbot@lists.linux.dev>; Fri, 18 Dec 2026 22:55:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C6427606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=WRImox+r
Received: by mail-ot1-f50.google.com with SMTP id 46e09a7af769-86649c37069so143005a34.3
        for <syzbot@lists.linux.dev>; Fri, 18 Dec 2026 14:55:05 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797634505; cv=none;
        d=google.com; s=arc-20260327;
        b=FzPvG4usba4YLMv895dgTIa2RhEUregL8j8eKgjbNOirRmCgzAHeoIBac+wo3ySET9
         UyBVCDhWvuZ7vXZjckLJ7Sn32FhPrgg8WlFhWBpN5rlyLqLQG1Z31T6Vpvf2AN+resoC
         sKJoys2SQqhP7/0mLlVr5SUFhs6ty/jcO2rxM8VtTLqMT7JZ/5XVj3d1ehUzdDFWUeEh
         C4VWH2Z1+rUrUw04ftxO8ff8JqUa8v04Jj2PpVIaWtMo7p7HtlUAdE/mtR7O+w86Q2P/
         HQcRombmcRppxiSnOhf+C/mjafU1bjueREivYlDg8weLTuPkzi+YP650d+HfjpOVmG9a
         zIig==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=DXBuzYNOqFaK+MhyGgVzZodEuEWj3f3tKukPaqcp9wg=;
        fh=VcFeMKXD3yzD9Pd4q3nWrNf+ijOT0i0S2ltQjioIpGI=;
        b=Eoj/A7oyge0AQaz48rwx4rUcr+RFdf171GyewKCmxSY/YhrxjdllbSeXAuAMXHrt9v
         YdjLVWeZWIojV0YtOOyBrC9cgi4CZH2cTL6hO9kDsut9FYeuo6EMrxdL04orJ64vEdR4
         GEf8akZ3CnsKqHLs9Xee1+7DTDLX3XwfucWs8hUsUtPRXrN+FgAnIV23SuhdIQysGIm8
         z+ECwm9q03utsWt45Y3bQ0V6m1qmka8A57eAICdNvQrOm2jidy8aH/9ZGupXuaCirJZx
         ofaeA75SJLhbib5E2vePajCorwbTO4xCAyphDuaww+2hOpePvRUZSkwnkqA3g1ityW8a
         +UOQ==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797634505; x=1798239305; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=DXBuzYNOqFaK+MhyGgVzZodEuEWj3f3tKukPaqcp9wg=;
        b=WRImox+rZr0i7BQdjdKcTydCFgStQBDALK9wXEbYbezbDJV8RCfQ+Ofn+j2+wnDEr/
         c0LRlo9xG5xDjoAvjfdABkdkbDQLecUR23eUWaW94uaSgRWD9Wd61SyOZDIzmDwjrdIS
         1DR0zsolmn1Z6m/AW2+nc/678QPwy6xrCMxM91t5WKDV+pUHfwEYgvGF6TvI8ZRS3zse
         WjS8hY6QwNI2uuC2QRW10OXDjO64rCKThZTzFvMyFCCDhtZ/sT1CHl0mFWuYG0pAbvFV
         dSMB0qrYmlM6Sl3LAfEF1giUkOHww1iwG80rjjNCHlyThNx88YmYlMLxHyAidu/hQo/W
         UrXQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797634505; x=1798239305;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=DXBuzYNOqFaK+MhyGgVzZodEuEWj3f3tKukPaqcp9wg=;
        b=dP247FQALa4MyKxoBRONgtG/wF5hCyYM36K72twZBKAZ5YqFSg09uQqpMnL0sEbU/l
         wLjYoPHzzoeV4ot1EvTKzz0nBOGqLr1FyxK2Zc4Xz3dOOr8Wt1u4ne4Y4ZvUJ3kYpOt2
         HGOGn896FLJjTkcUjqCblYupHzhB2ImYEb5FVNI2IOTTiMIX6pxsNITveFutjkwKg0kU
         sedIo86fEQOBqu6IRRcSWNo0YwkT89vwDV2LIqexZ+K/+NkAE7CBi4C+yzJJyDtkC0P1
         GIiPUDlYfjl5o/UoKPTW4v2YS/9VaTKY2PrBMZRFdM2RB2Xn1KooLQi1ImLagbdtvKgE
         DrRg==
X-Forwarded-Encrypted: i=1; AL+hErEKPSO1N7fdx7ZUnNblW/rtZ7xZUHnUYm2sKas6DcW9LT5GiYbtcZYLQdSWlb2iJWeEyDmN6aQ=@lists.linux.dev
X-Gm-Message-State: AB4q+uGvsRJO1PUwzrZJiNCBZ9Aj/rPUeYj7KpS1TwOVTF2pJbMq8Vo+
	y5B7vIwdEYNq2DmRX7YZRRhMKgNCZDkZqNaVT8PTopCoDONLufAm6pqRnhVoZOhuyuTwOgj66+K
	yu5mDilvNV/Dd89010iaAeJHhZmS7ArhN3LtUPfAD
X-Gm-Gg: AZFdTZfksbF5x91sMzY8/ZBVUoVujtbsrOnqXM89TwWVRXtkDMJ/TxZT5f9SseC3E2w
	UjWVpJFhNJPjcPCOFgPdis2EsHq9oVuAKBmm6SuBmt8vUTccM19H2RO+pb5imsywvuEWWg5SwRL
	qQsKcrJl63xdRpPGnoUPLLDeyaq/TOqTIpm//olsZjaSm/8SIngo+kLqSFZz9/vnSD8zoohgIJS
	/lEpYNtDcr2fChLVfTA62jh4/JRoeqUDzyJuEYB5fQh1dM+sTwubLZ6V+EkVWUrhA+PfB0aZ7R1
	WoR9Ssx+TyXvvObpICfGqGdjLGPY1sxNKnNLaNciZUwpRYb+hvyR02wmGfs1t0hPqawphpSPh7l
	3UR4kmM3uoIs5ZW0l/i3iPWMkoBtdq0TE4tqoRMub+J6XwlY/Qq4bSojOMKRo57P4wjXzcd8Foi
	BNGe4OO4IiFeZg2Unkk4fYgVFk3k4t4bm6dcc+r4XYSH+kAGu50wXkPyHPB0igYy48wswr5pc=
X-Received: by 2002:a05:6830:4c0a:b0:864:52bf:581e with SMTP id
 46e09a7af769-8664bad71demr134613a34.28.1797634504070; Fri, 18 Dec 2026
 14:55:04 -0800 (PST)
X-Mailing-List: syzbot@lists.linux.dev
List-Id: <syzbot.lists.linux.dev>
List-Post: <mailto:syzbot@lists.linux.dev>
List-Help: <mailto:syzbot+help@lists.linux.dev>
List-Subscribe: <mailto:syzbot+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:syzbot+unsubscribe@lists.linux.dev>
List-Owner: <mailto:syzbot+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <cc82c117-3054-479a-b44b-ec6fd716430d@mail.kernel.org>
In-Reply-To: <cc82c117-3054-479a-b44b-ec6fd716430d@mail.kernel.org>
From: Aleksandr Nogikh <nogikh@google.com>
Date: Fri, 18 Dec 2026 23:54:52 +0100
X-Gm-Features: Aa3M54oeRZVo2hI94y2E85DOSAsSHBoXZNLW5tRMU76BNs3EwZMih6BKHas23u8
Message-ID: <CANp29Y59aSnk2kTv7dc_30NQobJg8Xy78Xz2y2VOYf2FKbYz3w@mail.gmail.com>
Subject: Re: [PATCH RFC] fhandle: validate dentry connectedness without warning
To: syzbot <syzbot@kernel.org>
Cc: syzkaller-upstream-moderation@googlegroups.com, syzbot@lists.linux.dev
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

#syz hold

On Fri, Dec 18, 2026 at 1:47=E2=80=AFPM 'syzbot' via
syzkaller-upstream-moderation
<syzkaller-upstream-moderation@googlegroups.com> wrote:
>
> do_sys_name_to_handle() hits a WARN_ON(path->dentry->d_flags &
> DCACHE_DISCONNECTED) when name_to_handle_at() is called with
> AT_HANDLE_CONNECTABLE. Commit c374196b2b9f ("fs: name_to_handle_at()
> support for "explicit connectable" file handles") disallowed combining
> AT_HANDLE_CONNECTABLE with AT_EMPTY_PATH under the assumption that path
> lookup would never return a dentry with DCACHE_DISCONNECTED set. That
> assumption is false for two reasons: connected dentries can retain or
> inherit DCACHE_DISCONNECTED (such as when d_splice_alias_ops() moves a
> disconnected alias into place via __d_move() before clear_disconnected()
> runs, or when __d_alloc_parallel() propagates DCACHE_DISCONNECTED downwar=
d
> to child dentries while clear_disconnected() only clears it upward), and
> genuinely disconnected dentries can still be reached via path lookup
> without AT_EMPTY_PATH (such as through /proc/self/fd/ magic symlinks or
> cloned bind-mounts of open_by_handle_at() file descriptors).
>
> Remove the WARN_ON() from do_sys_name_to_handle() and introduce
> exportfs_can_encode_dentry() to check whether a dentry can be encoded wit=
h
> the requested flags. WARN_ON() must not be used for conditions that can
> legitimately happen; pr_err() should be used instead if logging is
> necessary, while here returning -EINVAL silently is appropriate. Simply
> rejecting DCACHE_DISCONNECTED would spuriously fail valid connected paths
> that still carry the flag, whereas removing the check altogether would
> allow IS_ROOT non-directory dentries into exportfs_encode_fh(), where
> dget_parent() would pass the non-directory inode itself as the parent to
> exportfs_encode_inode_fh().
>
> When EXPORT_FH_CONNECTABLE is set, exportfs_can_encode_dentry() rejects
> non-directory root dentries (!d_is_dir(dentry) && IS_ROOT(dentry)) and
> verifies actual tree connectedness via dentry_connected(), which is updat=
ed
> to use READ_ONCE() on d_flags with a lockless fast path when
> DCACHE_DISCONNECTED is unset. Calling exportfs_can_encode_dentry() in bot=
h
> do_sys_name_to_handle() and exportfs_encode_fh() ensures unencodable
> dentries are rejected with -EINVAL across all callers while allowing
> connected dentries that still carry DCACHE_DISCONNECTED to succeed.
>
> Fixes: c374196b2b9f ("fs: name_to_handle_at() support for "explicit conne=
ctable" file handles")
> Assisted-by: Gemini:gemini-4-hydrogen Gemini:gemini-4-carbon Gemini:gemin=
i-3.8-flash syzbot
> Reported-by: syzbot+3b1dca065d7c06037b00@syzkaller.appspotmail.com
> Closes: https://syzkaller.appspot.com/bug?extid=3D3b1dca065d7c06037b00
> Link: https://syzkaller.appspot.com/ai_job?id=3D25ad0a44-33d6-4186-bcef-a=
1139b1f7e9d
> To: "Amir Goldstein" <amir73il@gmail.com>
> To: "Christian Brauner" <brauner@kernel.org>
> To: "Chuck Lever" <cel@kernel.org>
> To: "Jeff Layton" <jlayton@kernel.org>
> To: <linux-fsdevel@vger.kernel.org>
> To: <linux-nfs@vger.kernel.org>
> To: "Alexander Viro" <viro@zeniv.linux.org.uk>
> Cc: "Jan Kara" <jack@suse.cz>
>
> ---
> diff --git a/fs/exportfs/expfs.c b/fs/exportfs/expfs.c
> index b5768f94f..eaf514507 100644
> --- a/fs/exportfs/expfs.c
> +++ b/fs/exportfs/expfs.c
> @@ -72,8 +72,11 @@ find_acceptable_alias(struct dentry *result,
>
>  static bool dentry_connected(struct dentry *dentry)
>  {
> +       if (!(READ_ONCE(dentry->d_flags) & DCACHE_DISCONNECTED))
> +               return true;
> +
>         dget(dentry);
> -       while (dentry->d_flags & DCACHE_DISCONNECTED) {
> +       while (READ_ONCE(dentry->d_flags) & DCACHE_DISCONNECTED) {
>                 struct dentry *parent =3D dget_parent(dentry);
>
>                 dput(dentry);
> @@ -406,6 +409,29 @@ int exportfs_encode_inode_fh(struct inode *inode, st=
ruct fid *fid,
>  }
>  EXPORT_SYMBOL_GPL(exportfs_encode_inode_fh);
>
> +/**
> + * exportfs_can_encode_dentry - check whether a dentry can be encoded
> + * @dentry:   the object to check
> + * @fh_flags: properties of the requested file handle
> + *
> + * Returns true if a file handle with @fh_flags can be encoded for @dent=
ry.
> + */
> +bool exportfs_can_encode_dentry(struct dentry *dentry, int fh_flags)
> +{
> +       if (!(fh_flags & EXPORT_FH_CONNECTABLE))
> +               return true;
> +
> +       /*
> +        * A connectable file handle requires a connected dentry, and for
> +        * non-directories it also requires a parent directory.
> +        */
> +       if (!d_is_dir(dentry) && IS_ROOT(dentry))
> +               return false;
> +
> +       return dentry_connected(dentry);
> +}
> +EXPORT_SYMBOL_GPL(exportfs_can_encode_dentry);
> +
>  /**
>   * exportfs_encode_fh - encode a file handle from dentry
>   * @dentry:  the object to encode
> @@ -422,6 +448,9 @@ int exportfs_encode_fh(struct dentry *dentry, struct =
fid *fid, int *max_len,
>         struct dentry *p =3D NULL;
>         struct inode *inode =3D dentry->d_inode, *parent =3D NULL;
>
> +       if (!exportfs_can_encode_dentry(dentry, flags))
> +               return -EINVAL;
> +
>         if ((flags & EXPORT_FH_CONNECTABLE) && !S_ISDIR(inode->i_mode)) {
>                 p =3D dget_parent(dentry);
>                 /*
> diff --git a/fs/fhandle.c b/fs/fhandle.c
> index 0af3f557e..a91012e62 100644
> --- a/fs/fhandle.c
> +++ b/fs/fhandle.c
> @@ -33,11 +33,10 @@ static long do_sys_name_to_handle(const struct path *=
path,
>                 return -EOPNOTSUPP;
>
>         /*
> -        * A request to encode a connectable handle for a disconnected de=
ntry
> -        * is unexpected since AT_EMPTY_PATH is not allowed.
> +        * A connectable handle requires a connected dentry, and a parent
> +        * directory for non-directories.
>          */
> -       if (fh_flags & EXPORT_FH_CONNECTABLE &&
> -           WARN_ON(path->dentry->d_flags & DCACHE_DISCONNECTED))
> +       if (!exportfs_can_encode_dentry(path->dentry, fh_flags))
>                 return -EINVAL;
>
>         if (copy_from_user(&f_handle, ufh, sizeof(struct file_handle)))
> diff --git a/include/linux/exportfs.h b/include/linux/exportfs.h
> index c835bc64f..e3d1e50b4 100644
> --- a/include/linux/exportfs.h
> +++ b/include/linux/exportfs.h
> @@ -318,6 +318,7 @@ extern int exportfs_encode_inode_fh(struct inode *ino=
de, struct fid *fid,
>                                     int flags);
>  extern int exportfs_encode_fh(struct dentry *dentry, struct fid *fid,
>                               int *max_len, int flags);
> +extern bool exportfs_can_encode_dentry(struct dentry *dentry, int fh_fla=
gs);
>
>  static inline bool exportfs_can_encode_fid(const struct export_operation=
s *nop)
>  {
>
>
> base-commit: 0c2bc7e77f8a46125d6da37a048612fe7dd4be24
> --
> This is an AI-generated patch subject to moderation.
> Reply with '#syz upstream' to Sign-off the patch as a human author
> and send it to the upstream kernel mailing lists.
> Reply with '#syz reject' to reject it ('#syz unreject' to undo).
> Reply with '#syz hold' to stop reporting the bug further ('#syz unhold' t=
o undo).
>
> See https://goo.gle/syzbot-ai-patches for information about AI-generated =
patches.
> You can comment on the patch as usual, syzbot will try to address
> the comments and send a new version of the patch if necessary.
> syzbot engineers can be reached at syzkaller@googlegroups.com.
>
> --
> You received this message because you are subscribed to the Google Groups=
 "syzkaller-upstream-moderation" group.
> To unsubscribe from this group and stop receiving emails from it, send an=
 email to syzkaller-upstream-moderation+unsubscribe@googlegroups.com.
> To view this discussion visit https://groups.google.com/d/msgid/syzkaller=
-upstream-moderation/cc82c117-3054-479a-b44b-ec6fd716430d%40mail.kernel.org=
.
