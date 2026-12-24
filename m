Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.161.54
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798110497;
	b=13Wd6q2eB2/PcaFkD4JAmLYRDyzfZiSFm24ZA1yujhiI03HxnrrhGIf+1+HZDDmpDbfY
	 OgS9avrlppA4S71qrCVpME59vpwOD3gGRdKhO1+GXkxwa7LCNJqYBlqk4et3dQoXdkUF0
	 j34PKoobyPQgrqy/nB+YPKphWtd9r4RR36EbNcTbSompHFZAuoFcpQ7d70daSfsUU4kn+
	 NLIO/+E16gAKH1DlPjhYKcgqhPRBeB6LSd1o2zVUfLD38s3safkR01FKOOvIlr3EWPPzw
	 ks87fbtp+FEqsgNyhZGGi5Qyo5qXKkBfvDV9ScF/WClm8PvSOaEkTPAQ/ooDTOwSyZA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798110497;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=9cSJTltfninENgW/U27t1so9lCa9EFQQ14rHLSYOM7k=;
	b=R7UBeb/UAG1wRfZ8TMB/Ufoc/bDgU/HAvhRw5DMdM++0raZW2+m6jCDTJqO6T45K/5SJ
	 uFBPVCEszoqS0QHHw+1gWkfhU0oqOhP16t+wGkg7NPQ6av0DTrjJE2G6MuE35jxfflrcj
	 jIeS5RHZ4b994Qhr7/55ktOT3Q8iDj8evv99ouYRDsQUWm39CmgWHbUY75/D4V7pRrHeI
	 vzCUHBPtXqHCWHcpUAdUJvW4qiNLhd3420CNu9wVs3rctV11KjDrsaTK9usIbZprUAwfc
	 cLoR/DrU2Myessj6T+Tjp9S2shFCslow7BiW3U6lIo53pW9GdIQqhauds2fGc2GhnWw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=XV0t4R+X;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.161.54
Received: from mail-oo1-f54.google.com (mail-oo1-f54.google.com [209.85.161.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 207EE606A31A
	for <syzbot@lists.linux.dev>; Thu, 24 Dec 2026 11:08:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 207EE606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=XV0t4R+X
Received: by mail-oo1-f54.google.com with SMTP id 006d021491bc7-721abbc688fso921026eaf.3
        for <syzbot@lists.linux.dev>; Thu, 24 Dec 2026 03:08:16 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798110496; cv=none;
        d=google.com; s=arc-20260327;
        b=ntqHzffvadCJhtStgTKfVwof1B6YmFBOobk/FCOniBvUCE0ENgHHkP7lsYGNwyhuRo
         zTeRYFHOzHqwNVr6p/6Dmo42fKxUr1w1pv9c6AtyzrPTXkaYrIGTCJ1CYrbD3fLiMu7G
         OGgzGGXbC+unmbVJL0/jYF3YcOv3GSVYwY3zn5uMg1XGyf1Pd8DgCkwPJUPbrKAnEEQu
         MBSU2kzm5zHsplpUACh/MV9KTiCSe5a/137M8KILovRTV5boXzrFfb3OarY1s3alOo0x
         Gg1TYA/KVPiBzQ+bxXuIaDsA6HHEMEFLkaqPnoeOOajPrA0QD0btDffUpL8KvkelmGem
         6Lqg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=9cSJTltfninENgW/U27t1so9lCa9EFQQ14rHLSYOM7k=;
        fh=EEdL76phDsXsPAKOXWd6cFUGw8C7g+Tk/vCkj4UwWRM=;
        b=GxUWGQI4hhefkvX0tvv9aQ4jviKcwe+X8QpF//PphQjAq22DgZSWgITxPcNQBLazxE
         +rPbBUY5P8SCWjLSgRRgcruZ3R6Fu/45gydlmpGPK41Ia1sa/5x2v5QfjpIvHRad56p7
         r0FzZFrIwLlzE6KNpdWv4lgN4sR9K51g4Vs5NW1Ebmw7M1RYW190Wdg+Q3zCEJYlrRaJ
         oSSH1Gz00vdcQQaKcCLgG9JgFGj2hJqzaJht9zpowu7S6e0TnEG5QCrT7NCIvoYu4lFV
         WunjE058Vvve6lr2ps38jDGJuk7P6zI3YlwUdVA+vUThAEMYbgLIey2847gDWQdwIyM0
         fDAw==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1798110496; x=1798715296; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=9cSJTltfninENgW/U27t1so9lCa9EFQQ14rHLSYOM7k=;
        b=XV0t4R+XHLaPWd2nzxXYsuXLQtShEV13aSxHsj96if6R38QLSO9UdOuBlheibgb5LM
         vEdXEyDpbRVMLS1cmL/4p1pHXi7iNy8/4HMi1Ei7A2Fe0IS3aB3pHVNdv5P8XiFAjAo6
         GhwtNS8s1hWed6ZcGVKF/BEwF5OOqKQwC0ZfaqNrFV6ReuMPTWsHkrG2V5LovtYSERtW
         JtNJgdvVpJcfPRbYk9yhMq+lLftywSvtXOYh/xe/XpdjiqazIXJWDy4lC6zU1XVcxW1q
         FTicoXwJhyRGKeVApyigaGsNMjEuAIWE9Sw/ClNhidsJPKLub00IFb7LR3WHtMEsmyHX
         14ig==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798110496; x=1798715296;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=9cSJTltfninENgW/U27t1so9lCa9EFQQ14rHLSYOM7k=;
        b=VtZ995ElXDjDnGYMRAmP14Sx6RKQaKDXOGev6w27SjlLeSXtZ8boHr9s7HzontyfFC
         316Lu8H+AOIVJ8imoZi81CBZM39Uv2Of2T96qgOMHTwmYhSOyIBtSZ3cy1zTm8W4N2l9
         oyp1A6FvAoWnz8bylj9uXKhwXBWWKmJ1Ir6e9d3VXqvo6MQ4grBGUziZGEdMyJz3SlAG
         l/VxU/g+aKZUFodJVe9Q/WxPZ4b3Q2KEym9OUmM9yQOCVl/n0v1opEW/Goducu09d5JM
         ZPHDBXeti7uXEmSfdUaOHr7B1wvDIvzh/WHVnIk7E/MTiYZouRCW8eo0ujerfFqvQ0Ej
         p2uQ==
X-Forwarded-Encrypted: i=1; AL+hErH1FnH25cZ709ruH62zmb+v9sP0uYfeeeuZX5Gs6VPastO93EgdR9DNuS6f0O6PHwvbpstkjLA=@lists.linux.dev
X-Gm-Message-State: AB4q+uGZVkSvfvPO8GhNuheTzDobsBcKoeddrB8UBm3aLbEuvLJ5LY2/
	oIrU/QfUxnCKle9DrrZjNps3EL0Yhqr7Jlqs4t0HWprjBZlJ4bw8ttg4k7Pdu5CyS19b0+78jlY
	uoycws1+TRO+Y4Wj88jooNCvj6Df2mXwYloPw1dSj
X-Gm-Gg: AZFdTZfkE4pa+BI4x7Y8kjFWh0VaILsANZtVf3v3TnsfGidji5XP+DlQ/PcdGV4l1Af
	WRs6TlvkQ75Q0rTbR26WdQOL8iq5XJmKR+Xo3R2wTZ8yEMqDNLDM/xdkk+CRY/6A/yv0LHwELCo
	RvNvCGWEWPZVKziYiHtgGTNd6nafTvNmDkeTwJvn/RgQgJNb0W929UNlhkCf6MOY59jkwPPATT1
	3DBHYhUvXpxxd+nQduNCzR1HM8oGJwDREdRMXLWKJ1wERBLMbdwocM2bbveimX0CDS3XMcsS6v0
	rbVXKLTn/YFGEEA8L3TAqrw+JKF/JD2RgBl40ogKs8SLQ0Woen3hueRenxgyX4+xtQATOqoujqM
	ECWaJRCI6pGgAYqARZxxiXJ0qEFZrVDFkhmiABHi1xcB7iELoyrKOx1p//oO+4UtaBvj1nvOtKl
	FJYIdzSV/Td6XVJvJO9WlOuvzkKqpFhTs7gUzZuGllJJBaH4JaPDjEgqLl0P47Fg8od4uGjASJF
	zOP5eyDtOOxOXJbrcRVHQUbb4Bt+FDV
X-Received: by 2002:a05:6820:162a:b0:733:a369:983b with SMTP id
 006d021491bc7-73ac807b2ebmr6022648eaf.75.1798110495511; Thu, 24 Dec 2026
 03:08:15 -0800 (PST)
X-Mailing-List: syzbot@lists.linux.dev
List-Id: <syzbot.lists.linux.dev>
List-Post: <mailto:syzbot@lists.linux.dev>
List-Help: <mailto:syzbot+help@lists.linux.dev>
List-Subscribe: <mailto:syzbot+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:syzbot+unsubscribe@lists.linux.dev>
List-Owner: <mailto:syzbot+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <dafa5c81-f95a-4728-9819-aac273228d70@mail.kernel.org>
In-Reply-To: <dafa5c81-f95a-4728-9819-aac273228d70@mail.kernel.org>
From: Aleksandr Nogikh <nogikh@google.com>
Date: Thu, 24 Dec 2026 12:08:04 +0100
X-Gm-Features: Aa3M54o7d1NAekQSFrAAc6fYoqN0qR6yc04BRQ0Q2cv_4YxytsqB2SJFxCHLErE
Message-ID: <CANp29Y5w1bJ1O_jzN5WWAqE0LgKYxi6UZdMpsCvLZm8yCOwSHw@mail.gmail.com>
Subject: Re: [PATCH RFC] dm-table: do not overwrite t->type for empty
 request-based tables
To: syzbot <syzbot@kernel.org>
Cc: syzkaller-upstream-moderation@googlegroups.com, syzbot@lists.linux.dev
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

The fix looks right, but please update the description:

1. Say explicitly that this is memory corruption: the bio-based front pad
   is sized from sizeof(struct dm_mpath_io), but multipath_map_bio() uses
   multipath_per_bio_data_size(), so every mapped bio writes
   sizeof(struct dm_bio_details) bytes before the bio allocation.

2. The early return is needed for the non-immutable "error" target, not
   to skip the iterate_devices check (empty tables pass it anyway).

On Wed, Dec 23, 2026 at 7:37=E2=80=AFPM 'syzbot' via
syzkaller-upstream-moderation
<syzkaller-upstream-moderation@googlegroups.com> wrote:
>
> In dm_table_determine_type(), the verify_rq_based path unconditionally
> overwrites t->type with live_table->type when the table has no underlying
> devices. If an empty request-based table (such as a multipath target with=
 0
> priority groups and the default request-based queue_mode) is loaded onto =
a
> mapped_device whose live table is bio-based (DM_TYPE_BIO_BASED or
> DM_TYPE_DAX_BIO_BASED), t->type is silently changed to the bio-based type=
.
> This bypasses the is_valid_type() check in table_load() and allows a
> request-based target instance to be bound to a bio-based mapped_device
> whose md->queue was never initialized via dm_mq_init_request_queue(),
> leaving md->queue->requeue_work and its embedded timer_list
> zero-initialized.
>
> When such a mismatched multipath table is suspended with
> dm_noflush_suspending() returning false, multipath_presuspend() calls
> queue_if_no_path() and process_queued_io_list(), which sees m->queue_mode
> =3D=3D DM_TYPE_REQUEST_BASED and invokes dm_mq_kick_requeue_list(). That
> reaches kblockd_mod_delayed_work_on() -> mod_delayed_work_on() ->
> __timer_delete() on the uninitialized timer_list, triggering an "ODEBUG:
> assert_init not available (active state 0)" warning. The same type mismat=
ch
> also causes dm_table_alloc_md_mempools() to size bio-based bio_set front
> padding using the request-based ti->per_io_data_size instead of
> multipath_per_bio_data_size(), and would allow a pure request-based targe=
t
> without a .map callback to be loaded onto a bio-based device.
>
> Remove the dm_get_live_table() lookup and t->type =3D live_table->type
> assignment from the list_empty(devices) branch under verify_rq_based,
> leaving only the early return 0. That inheritance was added by commit
> 6936c12cf809 ("dm table: fix 'all_blk_mq' inconsistency when an empty tab=
le
> is loaded") to preserve all_blk_mq and distinguish legacy from blk-mq
> request-based types; DM now has only a single request-based mode
> (DM_TYPE_REQUEST_BASED), and every path reaching verify_rq_based already
> has t->type set to DM_TYPE_REQUEST_BASED. Preserving t->type lets
> table_load() reject bio-based to request-based transitions with -EINVAL v=
ia
> is_valid_type(), while keeping the early return preserves legitimate empt=
y
> request-based tables that must skip the immutable target and
> iterate_devices checks. Dropping dm_get_live_table() and
> dm_put_live_table() also removes an unnecessary SRCU read-side critical
> section.
>
> Fixes: 6936c12cf809 ("dm table: fix 'all_blk_mq' inconsistency when an em=
pty table is loaded")
> Assisted-by: Gemini:gemini-helium Gemini:gemini-4-carbon syzbot
> Reported-by: syzbot+9cf2323736f7b184d7bd@syzkaller.appspotmail.com
> Closes: https://syzkaller.appspot.com/bug?extid=3D9cf2323736f7b184d7bd
> Link: https://syzkaller.appspot.com/ai_job?id=3Dde214094-bdf9-42fc-9392-7=
6e1da74c4cc
> To: "Alasdair Kergon" <agk@redhat.com>
> To: "Benjamin Marzinski" <bmarzins@redhat.com>
> To: <dm-devel@lists.linux.dev>
> To: "Mikulas Patocka" <mpatocka@redhat.com>
> To: "Mike Snitzer" <snitzer@kernel.org>
> To: "Mike Snitzer" <snitzer@redhat.com>
>
> ---
> diff --git a/drivers/md/dm-table.c b/drivers/md/dm-table.c
> index 48f25ab6b..a95a0ecc0 100644
> --- a/drivers/md/dm-table.c
> +++ b/drivers/md/dm-table.c
> @@ -983,16 +983,8 @@ static int dm_table_determine_type(struct dm_table *=
t)
>                 return -EINVAL;
>         }
>
> -       if (list_empty(devices)) {
> -               int srcu_idx;
> -               struct dm_table *live_table =3D dm_get_live_table(t->md, =
&srcu_idx);
> -
> -               /* inherit live table's type */
> -               if (live_table)
> -                       t->type =3D live_table->type;
> -               dm_put_live_table(t->md, srcu_idx);
> +       if (list_empty(devices))
>                 return 0;
> -       }
>
>         ti =3D dm_table_get_immutable_target(t);
>         if (!ti) {
>
>
> base-commit: 87b69755cfd30f028f8f8822a7f1ea88036f7d88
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
-upstream-moderation/dafa5c81-f95a-4728-9819-aac273228d70%40mail.kernel.org=
.
