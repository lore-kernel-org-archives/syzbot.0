Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.161.47
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798275936;
	b=Srjf+95A7I37NQdWi9wqeWCG7C4pzr/rGSrceER3W9jL0bkmeOZ044fxBd/eOCNUUH1F
	 kilimbrKiqFjAdw5BeKtZwp+ZDs6u4IOgx714XWKvdL3UVzxE3A410Z4xIWeD1OFUHImP
	 ygozNGwV1UJbdPqJ6gwwOd5LgnKuGd1htr5cvYf9HR3W6qqYSWowpG2J9g01x6DUzzCCf
	 UB6xGWZk4SxcXjzK+1XYh2+CWjEjllIAjZc2Yh628DM3tts+Oc5gsWR0aahWfWhl80oFM
	 xkKaSw0ZlHx9Wz36gLP9+e6IXaYSr26PxFa63R5y49raRSZjFzPeyn0mEfOBwifnB4A==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798275936;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=iKJBqIMMDq/ebbesud4JVKIa2ZkCJg/PsAFu5eIPr4Y=;
	b=oQGN5M9+zuiPV1c756+GyyVGtP/BkAuD0beHbad4M3V6cqt838XnbVbJb6zwE2X4zNPV
	 4A7N6KBNgEg4pPID+JCHvDgkvR3SiOmADr/8OLt7UDME06x87ecoQrmmPOxRETaY+iEg8
	 1FruDvrc/N5SrUG8OfYs9S4eaoH9fBnIRlBFaqq2x1Tj3OqWTQ4yVJgwXXYPd326MEbF5
	 ChYhlIOMB4q+UfYScdZExS3SRRI4qc7tF738IJsFwZiHpS/DqjFeRg0r4HbV2Zo6yah+8
	 REWu3LIrADGL/yNzxqVvQP1YTBLXx5IesTK7ctKXJvPaO4WsDP+dR0tCROPiAnWM08A==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b="BOS8uip/";
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.161.47
Received: from mail-oo1-f47.google.com (mail-oo1-f47.google.com [209.85.161.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4ED57606A31A
	for <syzbot@lists.linux.dev>; Sat, 26 Dec 2026 09:05:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4ED57606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=BOS8uip/
Received: by mail-oo1-f47.google.com with SMTP id 006d021491bc7-70bf1671c21so2468082eaf.1
        for <syzbot@lists.linux.dev>; Sat, 26 Dec 2026 01:05:36 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798275935; cv=none;
        d=google.com; s=arc-20260327;
        b=heRIRd0lL8iMSsR8IA6nHLt2BoteAicoSwUdVI2W7OpKGvGfsFxz/RYSckAOc5g26a
         SGYhczvnWJiFZ23cQpn5hX7w5AqeNaVsvIIerPMWzdTtJyFrDKGD/uWEOJXzx2nmKQqT
         /GCeDmshM5Ftyoy4l3ioDv/Ys0K954hqHFxRu9fESKn/XpPw6mSa574DPSCQqrTo0t32
         9OoVmg/HFCOj/dWjl7CLsiSCn4YWHNjz7+9mgF73a8W8l1byQ/WKKT3XGlaKQwpzC4RT
         PYTE3Lk7FEWUCQisfv7kO90ja4Px+cRFVdvfufJ8SDxGjekH4peAC+3894i2m9CbKiCq
         zYjg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=iKJBqIMMDq/ebbesud4JVKIa2ZkCJg/PsAFu5eIPr4Y=;
        fh=QJceAu2J7LTWj12zcbKG31blJABIDGC8m1WJ97iIKSE=;
        b=lJ4VlTPTLwWhTm42hwWPn3rJlqqb9bVNTpBxmmGy+TyZB50qwVHgGqDwwOh/Tve6ZG
         nYObzQsa0rAYy08cu2lbF1eJRa3RA7a/ZjZLd3G0hKnWdytgUZtL4Al5cIILEPz1UTkN
         BallFTy+JYv9eVEdOuOTC+7obcrJiQO9Wmhki6oSpIOZbGGTfxfEShqIorixT1P2PMlb
         K5xQaMhkdbu4AbfHVcCsQQOeTaFXFyjrF5x78HwnAWkCP65A3tbI+mViVVUEmlwhIhlN
         grG72FiT0OhkAJGfTANqfUiM2vsk1+2xBl/nljn/Aj/S9CX5lj8y5FfzCUtphg9whG9Q
         9OMQ==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1798275935; x=1798880735; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=iKJBqIMMDq/ebbesud4JVKIa2ZkCJg/PsAFu5eIPr4Y=;
        b=BOS8uip/ireEJ6j8bO6eWytoPTmdlDqlwyzCwZFmbduWqq0NSmIAFb6T0oaEptDSe/
         aK+2zzlNb4DwQ+70h1jK0K742KxjjETI7eSlJwDry/Q7vGUQHJGgclZwLDSuQP1jCuOX
         20zLpVTFwKqcMjeZEqyRpTNU/tEXyoubcSGQ1UtEo0R2jTANQ8AT7SwAxriCaq0xivB1
         sgchculDo8v14xKCdHYpo9GB4pKmVzxlrXUKFpIHKi7k1k+2+HYUlKUSAy1+BzGHl08h
         9TywbJ6/yfzlUuc7zxB2laxH8tArVAukz6XBsl0QPYNRsRBOWbpetd14laxMzMlJCfRe
         VakA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798275935; x=1798880735;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=iKJBqIMMDq/ebbesud4JVKIa2ZkCJg/PsAFu5eIPr4Y=;
        b=BQNilFVdaBHMjrKUwwHri5hjK07Yyf/zlwFCJj2nEVJ8wvx1UDn57lAJG4QPfrVuJS
         kQaTvsOO2z8U3+7mxI3ABKC9S/cWIroytekoNeGQPVEKzVRKbXIAGVbODS992FHjdjzj
         OgWbu/ny9Pf8X8iKHSs7/U4Fx6xw9DwjrpoRooZtX4UYytG6RQ6QJJoRgemVDiv/9+Sm
         pBa8kw0HF3YqKAQkZwsYiXXp3AvmZnrH2t5c8bP+RjlyiXYSvkxIJy4CkUxI3KTumla/
         pcDO7K+uHQIANWo2tlmjLb05dbudhEIGM+0vFvPptlSn/f9l+y52IFPS9uzSDZda4DWc
         Jgmw==
X-Forwarded-Encrypted: i=1; AL+hErH0hvODvIwxo4et8VgR3Zvoq1C/h7SeUJHjAyvGEe9ROCdV3/0mp0RKGb7uTf1q+2UpGETtyWk=@lists.linux.dev
X-Gm-Message-State: AB4q+uHdESUPRxHEZPhPVSBNL4Ohf8yP9+613WlHWaJzF6jNKwC81NHm
	BnJOIY9M/yOJLTs2iQv49tptzufZHSTThrwfiUJTKw/lRJHLrjz1CHI7uT5ulyewHNRaWJaqEKe
	CQNQBKfmT5Fy6xCsKf79ivhd11BqJp+PhczB+Q3XK
X-Gm-Gg: AZFdTZcn1RJ7GnA/6RPquW7pWDYcl5xnPFZamb6f3tHXwh8+0c3ASQytAzfaO77FKYW
	kPDUBYtXNluEah9B5vePmWjUnBBuS2XqgTvWcvNfmMV4TXNkCs5AOjUyS/0IYH0Z+RJ9vHQbJjb
	kebw5kmbj1WsXvPMIb8e8Sj7k5g56pMe7V9Kpi7rAKu9sytWacYt5zeNLGZtAuOpSJ9pIAP6l/2
	NfdiHnr3T+enOkhsEuCuvw63VxQbkGZi4lpxURfcCHLySjj8a9KHmhqK+UarguQn0eM0qPmMKQ9
	sr8xSuaJjLZqmQ4m0AeV7QTZ1sefvk0mNd69wTr3LPFWflWbxZ3qHWSbgStoHXWvTZF5pT//xY1
	lXunsRkhURCf9F3wrR++gKw1epFxcKOAIuVjDWkVPxR/hsNbb21afer1XPojKftNvS2gh6Wv7cz
	F3/Aj9CyE/IZmnW8lewVYe8zBmQOx3dXnuU7UTSMDmjtMaFuOKNoDjc+xI9H0K8sKEDNWAv7xjr
	dy7ktiYGHFLXVYGufP6ebQZYW9yyXLn
X-Received: by 2002:a05:6820:f06:b0:725:e17b:fa44 with SMTP id
 006d021491bc7-73ac505c484mr10580017eaf.41.1798275934692; Sat, 26 Dec 2026
 01:05:34 -0800 (PST)
X-Mailing-List: syzbot@lists.linux.dev
List-Id: <syzbot.lists.linux.dev>
List-Post: <mailto:syzbot@lists.linux.dev>
List-Help: <mailto:syzbot+help@lists.linux.dev>
List-Subscribe: <mailto:syzbot+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:syzbot+unsubscribe@lists.linux.dev>
List-Owner: <mailto:syzbot+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <35e9d2ab-ed29-4b49-80e6-09ad44fb25c8@mail.kernel.org>
In-Reply-To: <35e9d2ab-ed29-4b49-80e6-09ad44fb25c8@mail.kernel.org>
From: Aleksandr Nogikh <nogikh@google.com>
Date: Sat, 26 Dec 2026 10:05:23 +0100
X-Gm-Features: Aa3M54pgxwX4XmCq2VUtXeLOpqqeTexeTMf70MqxgYEMhis4uBRpqX1w9YIYrrQ
Message-ID: <CANp29Y4PSmVH9yBQFKW5iHUssBP1Ey3Ms-E3i4XQwY24s2Uw6A@mail.gmail.com>
Subject: Re: [PATCH RFC] f2fs: initialize io_sleep_time in get_lock_elapsed_time()
To: syzbot <syzbot@kernel.org>
Cc: syzkaller-upstream-moderation@googlegroups.com, syzbot@lists.linux.dev
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

#syz hold

On Sat, Dec 26, 2026 at 6:47=E2=80=AFAM 'syzbot' via
syzkaller-upstream-moderation
<syzkaller-upstream-moderation@googlegroups.com> wrote:
>
> When CONFIG_TASK_DELAY_ACCT is enabled, get_lock_elapsed_time() only
> assigns ts->io_sleep_time if current->delays is non-NULL. However, per-ta=
sk
> delay accounting is disabled by default at runtime (delayacct_on is 0), a=
nd
> allocation in __delayacct_tsk_init() can also fail, leaving current->dela=
ys
> NULL. Because callers pass uninitialized stack-allocated struct
> f2fs_lock_context instances (such as lc in __f2fs_build_free_nids()) to
> trace_lock_elapsed_time_start() and trace_lock_elapsed_time_end() declare=
s
> tts uninitialized on the stack, both lc->ts.io_sleep_time and
> tts.io_sleep_time remain uninitialized. When the f2fs_lock_elapsed_time
> tracepoint is enabled and lock hold time exceeds max_lock_elapsed_time,
> trace_lock_elapsed_time_end() reads those uninitialized fields to compute
> io_sleep_time and other_time and passes them to
> trace_f2fs_lock_elapsed_time(), triggering a KMSAN uninit-value report an=
d
> recording uninitialized stack-derived values in the trace event.
>
> Initialize ts->io_sleep_time to 0 in get_lock_elapsed_time() when
> current->delays is NULL. Since get_lock_elapsed_time() is the only functi=
on
> that populates struct f2fs_time_stat, this ensures io_sleep_time is alway=
s
> initialized for both lc->ts and tts without changing callers across f2fs.
> When current->delays is NULL, io_sleep_time is reported as 0 and any
> unmeasured time is accounted in other_time.
>
> Fixes: 79b3cebc70fc ("f2fs: add lock elapsed time trace facility for f2fs
> rwsemphore")
>
> Fixes: 79b3cebc70fc ("f2fs: add lock elapsed time trace facility for f2fs=
 rwsemphore")
> Assisted-by: Gemini:gemini-helium Gemini:gemini-4-carbon syzbot
> Reported-by: syzbot+026667137bdee0b9e030@syzkaller.appspotmail.com
> Closes: https://syzkaller.appspot.com/bug?extid=3D026667137bdee0b9e030
> Link: https://syzkaller.appspot.com/ai_job?id=3Da2ed6505-a23e-4481-8d57-7=
0bceb44fe73
> To: "Chao Yu" <chao@kernel.org>
> To: "Jaegeuk Kim" <jaegeuk@kernel.org>
> To: <linux-f2fs-devel@lists.sourceforge.net>
>
> ---
> diff --git a/fs/f2fs/checkpoint.c b/fs/f2fs/checkpoint.c
> index 5c5b45d3c..83909116b 100644
> --- a/fs/f2fs/checkpoint.c
> +++ b/fs/f2fs/checkpoint.c
> @@ -34,8 +34,7 @@ static inline void get_lock_elapsed_time(struct f2fs_ti=
me_stat *ts)
>         ts->runnable_time =3D current->sched_info.run_delay;
>  #endif
>  #ifdef CONFIG_TASK_DELAY_ACCT
> -       if (current->delays)
> -               ts->io_sleep_time =3D current->delays->blkio_delay;
> +       ts->io_sleep_time =3D current->delays ? current->delays->blkio_de=
lay : 0;
>  #endif
>  }
>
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
-upstream-moderation/35e9d2ab-ed29-4b49-80e6-09ad44fb25c8%40mail.kernel.org=
.
